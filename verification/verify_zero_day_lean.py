"""Fresh Lean verification of restricted Zero Day theorems."""

import hashlib
import os
import pathlib
import re
import shutil
import subprocess
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[1]
SOURCE = ROOT / "lean" / "ZeroDay"
TOOLCHAIN = "leanprover/lean4:v4.29.0"

HASHES = {
    "ZeroDayBoundedPast":
        "c6167bce93b50d16a54ab0ae2d8abbfe8cbcfc138b4e7436b65caee38ca27720",
    "ZeroDayFiniteRecords":
        "0e7b24d5e9d3b4dfab86e7394dafd3be121e7eaddc995c39d8080f39d8052d28",
}

EXPECTED = {
    "ZeroDayBoundedPast": """
        chain_length_le_rank
        bounded_has_max
        rank_iff_bounded_past
        exists_minimal_of_rank
        unique_first_of_bounded_past
        integer_arbitrarily_long_past
        integer_past_not_bounded
        integer_no_first_state
        natural_past_bounded
        natural_zero_first
    """.split(),
    "ZeroDayFiniteRecords": """
        bitWeight_le_one
        bitWeight_mono
        tally_le_capacity
        tally_mono
        tally_strict
        permanent_records_rank
        finite_records_chain_bound
        finite_records_unique_origin
        parity_flips
        parity_changes
        one_bit_memory_counterexample
        prefix_records_growth
        one_slot_growth_nonvacuous
    """.split(),
}

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}

def require(condition, message):
    if not condition:
        raise RuntimeError(message)

def run(args, cwd, env):
    result = subprocess.run(
        args,
        cwd=cwd,
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        timeout=180,
    )
    print(result.stdout, end="", flush=True)
    require(result.returncode == 0, args)
    return result.stdout

with tempfile.TemporaryDirectory(prefix="zero-day-lean-") as tmp:
    work = pathlib.Path(tmp)
    env = dict(os.environ, LEAN_PATH=str(work))
    lean = ["elan", "run", TOOLCHAIN, "lean"]

    version = run(lean + ["--version"], work, env)
    require("version 4.29.0" in version, "Wrong Lean version")
    require("98dc76e3c0a" in version, "Wrong Lean revision")

    total = 0

    for module, digest in HASHES.items():
        filename = module + ".lean"
        original = SOURCE / filename
        data = original.read_bytes()

        require(
            hashlib.sha256(data).hexdigest() == digest,
            "Source identity mismatch: " + filename,
        )

        source = data.decode()
        require(
            not re.search(
                r"\b(?:sorry|admit|sorryAx|native_decide|axiom|opaque)\b",
                source,
            ),
            "Forbidden declaration: " + filename,
        )

        shutil.copyfile(original, work / filename)

        output = run(
            lean + ["-o", module + ".olean", filename],
            work,
            env,
        )

        require(
            not re.search(r"\b(?:error|warning):", output),
            "Compiler diagnostic: " + filename,
        )

        found = {}

        for name, raw in re.findall(
            r"'([^']+)'\s+depends on axioms:\s*\[([^\]]*)\]",
            output,
        ):
            require(name not in found, "Duplicate audit: " + name)
            found[name] = {
                a.strip() for a in raw.split(",") if a.strip()
            }

        for name in re.findall(
            r"'([^']+)'\s+does not depend on any axioms",
            output,
        ):
            require(name not in found, "Duplicate audit: " + name)
            found[name] = set()

        expected = {
            module + "." + name for name in EXPECTED[module]
        }

        require(set(found) == expected, "Axiom inventory mismatch")

        for name in sorted(expected):
            require(
                found[name] <= ALLOWED,
                "Forbidden axiom: " + name,
            )
            print(name, "AXIOMS := PASS")

        total += len(found)

    require(total == 23, "Theorem count mismatch")
    print("FRESH_LEAN_BUILD := PASS")
    print("AXIOM_AUDIT := PASS 23/23")
    print("SOURCE_IDENTITY := PASS")
    print("UNIVERSAL_ZERO_DAY := OPEN")
