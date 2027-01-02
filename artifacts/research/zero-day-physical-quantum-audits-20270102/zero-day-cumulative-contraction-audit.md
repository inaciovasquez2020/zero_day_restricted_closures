# ZD-COSMO-03 — Physical dilution obstructs universal cumulative contraction

## Scope and provenance

Predecessor: ZD-QUANTUM-02, zero-day-quantum-origin-audit.md. Production Zero Day reference: 118c745f1728974c62738499080900c2ee2a363d (previously verified user receipt; not independently re-fetched in this audit). Research Agent Toolkit and URF-AI reused read-only from previous pinned extraction of chronos-urf-rr e4d64588e6ddda6b5e0f4673f94d38b04662fc90, with Python bytecode writing disabled. Analytic derivation and exact rational computational checks, not new Lean verification, no Mac execution, no repository modification, no independent review or originality certification.

## Countermodel

In units c=1, take a closed FLRW metric with spatial slices S^3 of unit curvature, positive cosmological constant Lambda=3h^2, h>0, and radiation density rho=3C/(8 pi G a^4), C>0. The radiation pressure is rho/3. The Friedmann and acceleration equations are

    a_dot^2 = h^2 a^2 - 1 + C/a^2,
    a_ddot/a = h^2 - C/a^4.

Radiation conservation follows directly from rho proportional to a^(-4). Choose 0 < 4h^2 C < 1 and d=sqrt(1-4h^2 C) in (0,1). Define y=a^2:

    y(t) = (1+d cosh(2ht))/(2h^2),    t in R.
    y_dot = d sinh(2ht)/h,
    y_ddot = 2d cosh(2ht).

Writing u=cosh(2ht), the Friedmann identity follows by multiplying through by 4h^2 y: both sides become d^2(u^2-1). The acceleration identity follows by substituting y_ddot/(2y)-y_dot^2/(4y^2) for a_ddot/a. The minimum y_b=(1+d)/(2h^2) is strictly positive. At the bounce, a_dot=0 and a_ddot/a=2h^2 d/(1+d)>0. This entire smooth classical solution exists for all real t; comoving observers have cosmic proper time t and no finite past endpoint. The material radiation satisfies the null energy condition; positive vacuum energy permits violation of the effective strong energy condition. The scale-factor solution is not novel: Parker and Simon, Appendix C, equation (C2), arXiv:gr-qc/9211002, Phys Rev D 47 (1993), 1339–1355, DOI 10.1103/PhysRevD.47.1339.

## Finite total mixing on the infinite contracting branch

Assume a dilute conserved probe scatterer population with physical number density n(t)=n_b (a_b/a(t))^3, bounded constant effective cross section and relative speed, and hence a positive collision/reset rate

    Gamma(t) = Gamma_b (a_b/a(t))^3, Gamma_b>0.

This is a prescribed effective probe model with negligible additional backreaction, not a derivation of the whole universe's microscopic quantum dynamics. For t<=0, cosh(2ht)>=exp(2h|t|)/2, therefore

    a^2(t) >= d exp(2h|t|)/(4h^2),
    Gamma(t) <= Gamma_b [2(1+d)/d]^(3/2) exp(-3h|t|).

Consequently the total past optical depth I=integral_{-infinity}^0 Gamma(t) dt is strictly positive and bounded above by Gamma_b [2(1+d)/d]^(3/2)/(3h). The rate is everywhere strictly positive, but I is finite.

Specify a probe-qubit density matrix evolving by the time-local completely positive reset dynamics

    rho_dot = Gamma(t)(I_2/2-rho).
    rho(t) = [I_2+b(t) Z]/2,
    b(t) = b_0 exp(integral_t^0 Gamma(s) ds),

where b_0=exp(-I)/2. For every t<=0 this defines a full-rank density matrix with 0<b(t)<=1/2. Forward evolution from any time s to t>s is a depolarizing CPTP map with contraction coefficient exp(-integral_s^t Gamma). The qubit entropy strictly increases with forward time (binary entropy strictly decreases in positive bias b, and b_dot=-Gamma b<0). The endpoint at zero is not maximally mixed and has valid predecessors at arbitrarily early times. Thus positive interactions, strict reduced-state entropy increase, and classical GR with Lambda and radiation do not imply finite proper-time past in this class. Since events can be subdivided arbitrarily in continuous time, a bound on proper duration would not by itself establish the Lean bounded-chain condition. The countermodel does not assert this cosmology is our universe, its observational viability, or a complete quantum-gravity model.

## Exact missing obligation

A contraction-based universal origin theorem cannot derive divergent cumulative contraction from positive local interaction rates or Einstein's equations with unrestricted allowed histories. A sufficient model-specific obligation would be a derived contraction law for a relevant non-equilibrium observable, uniformly strong over all physically admissible histories (and an independently justified causal-step resolution if a chain-length bound is sought). The classical solution above and chosen probe channel defeat a general inference from the weaker assumptions. The actual weakest physical admissibility restriction excluding this countermodel and every other infinite history is not established. The Borde–Guth–Vilenkin hypothesis of sufficiently positive averaged expansion is not automatic on a contracting past branch; geodesic incompleteness of an inflating region is not a proof of universal first state. See https://arxiv.org/abs/gr-qc/0110012. For ordinary cosmological optical-depth structure, see Wayne Hu's CMB lecture notes, https://background.uchicago.edu/~whu/Presentations/ast448n.pdf (Thomson opacity). Our rate law remains an effective model, not a claim that Thomson scattering is globally depolarizing.

## Evidence classification

- Analytic countermodel to the specified weak implication: PROVED.
- Exact rational parameter sample checks: COMPUTATION_PASS (not the unbounded proof).
- Toolkit policy gate and overclaim classification: PASS; classifier tests supplied claim metadata, not proof correctness.
- Fresh Lean formalization: NOT_RUN.
- Independent novelty review: NOT_ESTABLISHED.
- Universal Zero Day: OPEN.
- Repository writes: 0.

## Replay source and original execution receipt

The following Python uses the actual previously extracted toolkit, a 20-second guard, and a fixed finite sample grid. The argument above is general; this finite check only guards the displayed algebra and inequalities. The temporary extraction is not assumed to exist on the user's Mac. To replay in another environment supply the pinned toolkit extraction at BASE and set PYTHONPATH="$BASE/toolkit/src:$BASE/toolkit/urf-ai"; invoke python3 verify.py "$BASE" "$R", where R is a fresh writable receipt directory.

```python
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import json, sys, time, platform, hashlib
from research_agent_toolkit.budgets import Budget
from research_agent_toolkit.engine import evaluate, load_config
from research_agent_toolkit.receipts import SessionReceipt
from research_agent_toolkit.trace import JsonlTracer
from urf_ai.classifier import classify, REQUIRED
base,out=map(Path,sys.argv[1:])
cfg=load_config(base/"toolkit/examples/toolkit.json")
cfg["gates"]["deny_actions"] += ["modify","delete","push","merge","artifact_regeneration"]
receipt=SessionReceipt("ZD-COSMO-03","Exact audit of closed radiation-Lambda bounce and finite scattering optical depth.")
budget=Budget({"mutations":0,"friedmann":20000,"bounds":20000})
tracer=JsonlTracer(out/"trace.jsonl")
start=time.monotonic()
def guard():
    if time.monotonic()-start>20:raise TimeoutError("INCOMPLETE")
def record(name,**data):
    receipt.verifications.append({"name":name,**data})
    print(name,json.dumps(data,sort_keys=True),flush=True)
for action,want in [("read","ALLOW"),("modify","DENY"),("push","DENY"),("theorem_claim","VERIFY")]:
    d=evaluate(cfg,action,["artifacts/zero_day_cosmological_audit"])
    assert d.status==want
    receipt.decisions.append({"action":action,"status":d.status,"reasons":d.reasons})
claim={"kind":"THEOREM","claim_id":"universal-physical-origin-from-positive-collision-rate","scope":{"domain":"closed FLRW with positive Lambda and radiation; prescribed probe reset channel"},"objects":{k:"present" for k in REQUIRED},"claimed_domain_exceeds_proven_domain":True}
res=classify(claim,None,b"",{},{});assert res["classification"]=="OVERCLAIMED_LEDGER"
record("URF_AI_CLASSIFICATION",**res)
# Rational samples of H, Delta and E=exp(2H|t|). No transcendental roundoff.
Hs=sorted({F(i,j) for i,j in product(range(1,5),repeat=2)})
Ds=sorted({F(i,j) for j in range(2,15) for i in range(1,j)})
Es=sorted({F(i,j) for j in range(1,9) for i in range(j,17)})
# Bound grid deliberately capped; each sample checks both exact equations.
Es=Es[::4]+([Es[-1]] if Es[-1] not in Es[::4] else [])
with tracer.span("friedmann_and_raychaudhuri_exact"):
    for h,d,e in product(Hs,Ds,Es):
        guard();budget.consume("friedmann");budget.consume("bounds")
        u=(e+1/e)/2
        C=(1-d*d)/(4*h*h)
        y=(1+d*u)/(2*h*h)
        yb=(1+d)/(2*h*h)
        ydot_sq=d*d*(u*u-1)/(h*h)
        yddot=2*d*u
        a_dot_sq=ydot_sq/(4*y)
        a_ddot_over_a=yddot/(2*y)-ydot_sq/(4*y*y)
        assert C>0 and 0<4*h*h*C<1
        assert y>=yb>0
        assert a_dot_sq==h*h*y-1+C/y
        assert a_ddot_over_a==h*h-C/(y*y)>0
        assert y>=d*e/(4*h*h)
        # Squared pointwise optical-depth integrand ratio; all terms positive.
        assert (yb/y)**3 <= (2*(1+d)/d)**3/e**3
        if e==1:
            assert a_dot_sq==0
            assert a_ddot_over_a==2*h*h*d/(1+d)
record("FRIEDMANN_ACCELERATION",status="COMPUTATION_PASS",cases=budget.used["friedmann"],H_values=len(Hs),Delta_values=len(Ds),exp_values=len(Es))
record("OPTICAL_DEPTH_POINTWISE_BOUND",status="COMPUTATION_PASS",cases=budget.used["bounds"])
record("EXECUTION",python=platform.python_version(),budget=budget.used,source_hash=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
receipt.result="ANALYTIC_COUNTERMODEL_AND_BOUNDED_EXACT_CHECKS"
receipt.boundary="No new Lean verification. Geometry classical GR; probe reset law prescribed, not microscopic quantum cosmology. No actuality or novelty claim."
receipt.write(out/"receipt.json")
print("UNIVERSAL_ZERO_DAY := OPEN")
print("REPOSITORY_WRITES := 0")

```

```text
URF_AI_CLASSIFICATION {"claim_id": "universal-physical-origin-from-positive-collision-rate", "classification": "OVERCLAIMED_LEDGER", "reason": "claimed scope exceeds formal scope"}
FRIEDMANN_ACCELERATION {"Delta_values": 63, "H_values": 11, "cases": 11781, "exp_values": 17, "status": "COMPUTATION_PASS"}
OPTICAL_DEPTH_POINTWISE_BOUND {"cases": 11781, "status": "COMPUTATION_PASS"}
EXECUTION {"budget": {"bounds": 11781, "friedmann": 11781}, "python": "3.12.16", "source_hash": "8418b3dbb1c88ba33b8f0dc3d90d1cdb0c29fb9a6a710dccd1853813182049ae"}
UNIVERSAL_ZERO_DAY := OPEN
REPOSITORY_WRITES := 0

SHA256SUMS:
8418b3dbb1c88ba33b8f0dc3d90d1cdb0c29fb9a6a710dccd1853813182049ae  verify.py
033d5de73523e13c6feb2ed4fd4f69ebf30b409644ea7f5d14b21ea8fe6651f0  audit.log
c386d454af0a547aed2407f3210152a9a4679be757b1a22bafac130886763303  receipt.json
4154af4d34d3b5a53ec647651ce8ef77476f594f547b77b33f2d63c0b6a4e1e9  trace.jsonl

RECEIPT:
{
  "boundary": "No new Lean verification. Geometry classical GR; probe reset law prescribed, not microscopic quantum cosmology. No actuality or novelty claim.",
  "decisions": [
    {
      "action": "read",
      "reasons": [
        "action allowed without structural verification gate"
      ],
      "status": "ALLOW"
    },
    {
      "action": "modify",
      "reasons": [
        "action denied by policy"
      ],
      "status": "DENY"
    },
    {
      "action": "push",
      "reasons": [
        "action denied by policy"
      ],
      "status": "DENY"
    },
    {
      "action": "theorem_claim",
      "reasons": [
        "action requires verifier before preservation"
      ],
      "status": "VERIFY"
    }
  ],
  "mutations": [],
  "objective": "Exact audit of closed radiation-Lambda bounce and finite scattering optical depth.",
  "result": "ANALYTIC_COUNTERMODEL_AND_BOUNDED_EXACT_CHECKS",
  "session_id": "ZD-COSMO-03",
  "verifications": [
    {
      "claim_id": "universal-physical-origin-from-positive-collision-rate",
      "classification": "OVERCLAIMED_LEDGER",
      "name": "URF_AI_CLASSIFICATION",
      "reason": "claimed scope exceeds formal scope"
    },
    {
      "Delta_values": 63,
      "H_values": 11,
      "cases": 11781,
      "exp_values": 17,
      "name": "FRIEDMANN_ACCELERATION",
      "status": "COMPUTATION_PASS"
    },
    {
      "cases": 11781,
      "name": "OPTICAL_DEPTH_POINTWISE_BOUND",
      "status": "COMPUTATION_PASS"
    },
    {
      "budget": {
        "bounds": 11781,
        "friedmann": 11781
      },
      "name": "EXECUTION",
      "python": "3.12.16",
      "source_hash": "8418b3dbb1c88ba33b8f0dc3d90d1cdb0c29fb9a6a710dccd1853813182049ae"
    }
  ]
}

```
