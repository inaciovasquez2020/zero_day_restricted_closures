"""Verify the explicit Zero Day probability model."""

import hashlib
import json
import os
import pathlib
import re
import shutil
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[1]
SOURCE = ROOT / "lean" / "ZeroDay"
MANIFEST = ROOT / "verification" / "zero_day_probability_manifest.json"
TOOLCHAIN = "leanprover/lean4:v4.29.0"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}

def require(condition, message):
    if not condition:
        raise RuntimeError(message)

def run(args, cwd, env):
    result = subprocess.run(
        args, cwd=cwd, env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True, timeout=300
    )
    print(result.stdout, end="", flush=True)
    require(result.returncode == 0, args)
    return result.stdout

manifest = json.loads(MANIFEST.read_text())
require(len(manifest) == 10, "Module count mismatch")

with tempfile.TemporaryDirectory(
    prefix="zero-day-probability-"
) as tmp:
    work = pathlib.Path(tmp)

    dependencies = os.environ.get("LEAN_PATH", "")
    require(bool(dependencies), "Mathlib LEAN_PATH required")

    env = dict(
        os.environ,
        LEAN_PATH=str(work) + os.pathsep + dependencies
    )

    lean = ["elan", "run", TOOLCHAIN, "lean"]
    version = run(lean + ["--version"], work, env)

    require("version 4.29.0" in version, "Wrong Lean version")
    require("98dc76e3c0a" in version, "Wrong Lean revision")

    total = 0

    for item in manifest:
        module = item["module"]
        filename = module + ".lean"
        original = SOURCE / filename
        data = original.read_bytes()

        require(
            hashlib.sha256(data).hexdigest() == item["sha256"],
            "Source identity mismatch: " + module
        )

        require(
            not re.search(
                r"\b(sorry|admit|sorryAx|native_decide|axiom|opaque)\b",
                data.decode()
            ),
            "Forbidden source declaration: " + module
        )

        shutil.copyfile(original, work / filename)

        output = run(
            lean + ["-o", module + ".olean", filename],
            work, env
        )

        require(
            not re.search(r"\berror(?:\(|:)", output),
            "Compiler error: " + module
        )

        require("sorryAx" not in output, "Incomplete proof")

        found = {}

        pattern = (
            r"'([^']+)'\s+"
            r"(does not depend on any axioms|"
            r"depends on axioms:\s*\[[^\]]*\])"
        )

        for match in re.finditer(pattern, output):
            name, report = match.groups()
            require(name not in found, "Duplicate audit: " + name)

            if "does not depend" in report:
                axioms = set()
            else:
                raw = re.search(r"\[(.*?)\]", report, re.S).group(1)
                axioms = {
                    x.strip() for x in raw.split(",")
                    if x.strip()
                }

            require(axioms <= ALLOWED, "Forbidden axiom: " + name)
            found[name] = axioms

        require(
            set(found) == set(item["theorems"]),
            "Theorem inventory mismatch: " + module
        )

        total += len(found)
        print(module, "AXIOM_AUDIT := PASS", len(found))

    require(total == 90, "Total theorem count mismatch")

    print("FRESH_LEAN_BUILD := PASS")
    print("AXIOM_AUDIT := PASS 90/90")
    print("INTEGRATED_THEOREMS := 89")
    print("AUXILIARY_CONVERSION_THEOREMS := 1")
    print("EXPLICIT_MODEL_PROBABILITY := HALF")
    print("UNIVERSAL_ZERO_DAY := OPEN")
