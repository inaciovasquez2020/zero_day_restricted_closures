# ZD-COSMO-04 — Strict expansion, common past, and discrete local finiteness without Zero Day

## Provenance
Predecessor ZD-COSMO-03 receipt SHA256SUMS replay passed; production Lean reference 118c745f1728974c62738499080900c2ee2a363d is from the earlier user receipt (not independently re-fetched here). Reused the user's previously pinned Research Agent Toolkit/URF-AI extraction (chronos-urf-rr e4d64588e6ddda6b5e0f4673f94d38b04662fc90), read-only. New work: analytic proof and bounded exact rational computations. No authoritative Mac execution, new Lean proof, independent review, or repository writes.

## Exact known geometry
For h>0, C=1/(4h^2), unit positive spatial curvature, Lambda=3h^2 and radiation with rho=3C/(8 pi G a^4), define

    a^2(t)= (1+exp(2ht))/(2h^2), t in R.

Write z=exp(2ht), y=a^2, a_*=1/(sqrt(2)h). Then ydot=z/h and yddot=2z. Thus

    adot^2 = ydot^2/(4y) = h^2 y - 1 + C/y,
    addot/a = yddot/(2y)-ydot^2/(4y^2) = h^2-C/y^2,
    H=adot/a=h z/(1+z)>0.

The radiation conservation equation and pressure p=rho/3 are satisfied. The material radiation obeys the null energy condition; the effective vacuum-plus-radiation source need not obey the strong energy condition. At all finite t, a>a_*>0, H>0 and addot>0. In the past, a tends to a_* and H tends to zero. This is the known exact radiation-plus-Lambda ever-expanding solution in Ellis and Maartens, The emergent universe: inflationary cosmology with no singularity, Class Quantum Grav 21 (2004) 223, Eq. (10), https://arxiv.org/abs/gr-qc/0211082, DOI 10.1088/0264-9381/21/1/015. The elementary model does not exit inflation and is not claimed to reproduce observed cosmology.

The total past expansion to any finite t0 is log(a(t0)/a_*) = (1/2) log(1+exp(2ht0)), finite despite strict positive H. Hence the cosmic-time infinite-past mean H is zero. The Borde-Guth-Vilenkin positive averaged expansion hypothesis is not implied by strictly positive instantaneous expansion, and their theorem does not establish a unique first event. See https://arxiv.org/abs/gr-qc/0110012.

## Past causal geodesic completeness
For the FLRW metric -dt^2+a(t)^2 dOmega_3^2, the spatial geodesic equation implies constant k=a^2 |dx/dlambda|_{S^3}; this follows by differentiating a^4 g_{S^3}(xdot,xdot) using D^S_{lambda} xdot=-2 H tdot xdot. For proper-time parametrized timelike geodesics, dt/dtau=sqrt(1+k^2/a^2), bounded above by sqrt(1+k^2/a_*^2). Thus the past proper time is infinite. For affine-parametrized null geodesics with k>0, d lambda/dt=a/k >= a_*/k, so the past affine length is infinite. Smooth coefficients on compact intervals and the compact spatial sphere exclude a finite-t endpoint for either kind of geodesic: the bounded norm of the tangent and the smooth geodesic equation give continuation. Thus all past-directed causal geodesics are complete.

## Common-past criterion
For a spatially connected FLRW spacetime on (T_-,T_+) x S with a>0, chronology between (s,x) and (t,y) is equivalent to d_S(x,y)<integral_s^t du/a(u), for distinct times s<t (assuming the Riemannian distance is finite and defined as infimum of rectifiable lengths; strict inequality permits a suitable path). If the past conformal-time integral is infinite, any two events have a common strict chronological predecessor: choose a fixed spatial point and s sufficiently far in the past for both distances to be smaller than the respective conformal-time spans. Conversely for nontrivial S choose distinct x,y at distance d>0. If the past conformal integral to a fixed t is finite, it tends to zero as t approaches T_-. Choose t so the available conformal past is less than d/2. No point at earlier s has spatial distances to x and y both below that bound, by the triangle inequality. Thus common past for all event pairs is equivalent to infinite past conformal time for a nontrivial spatially connected FLRW product with no boundary included at T_-.

In the emergent solution a(t)<=1/h for t<=0, so the conformal past integral diverges. In fact every sufficiently early whole sphere is in the chronological past of a specified finite set of events, since the unit S^3 diameter is pi. This establishes common past globally, not just within a static patch.

## Discrete countermodel: Poisson causal-set sprinkling
Fix any constant intensity lambda>0 per unit spacetime volume and a Poisson point process with respect to the FLRW volume measure. Order distinct points by chronological precedence (or causal order; the comparability argument uses strict timelike precedence). The process is almost surely locally finite: every finite time slab with compact S^3 has finite volume, and the countable collection of integer-bounded slabs covers all bounded time intervals. Each order interval lies in such a slab. This is the usual kinematical causal-set construction, not a solution of a specified fundamental causal-set quantum dynamics. See Sumati Surya, The causal set approach to quantum gravity, https://arxiv.org/abs/1903.11544.

Define disjoint slabs B_n=[-(5n+1)/h,-5n/h] x S^3 for n=0,1,... . If j>i, the smallest time separation of an event in B_j to an event in B_i is (5(j-i)-1)/h >=4/h. Because a<=1/h throughout the past branch, their conformal separation is >=4>pi. Hence every event in B_j strictly chronologically precedes every event in B_i. Every slab has volume at least 2 pi^2 a_*^3/h >0, independent of n. Their Poisson nonempty events are independent with probabilities bounded below by 1-exp(-lambda 2 pi^2 a_*^3/h)>0. The second Borel-Cantelli lemma gives infinitely many occupied slabs almost surely. Alternatively, the probability of no occupied slab among N successive slabs is at most (1-p)^N ->0, and taking a countable union over starting indices proves the same claim.

On the single full-measure event of local finiteness and infinitely many occupied slabs, for any pair of sprinkled points, sufficiently early slabs lie wholly in both chronological pasts. Hence there is a sprinkled strict common predecessor. For any sprinkled point, choosing events from arbitrarily many occupied sufficiently early slabs makes arbitrarily long chains ending at it, with each point separated chronologically from the next. There is no first element or minimal element. These properties apply simultaneously to all points: the same occupied slabs supply predecessors for any finite time endpoints. Local finiteness concerns intervals, not the size of the whole ancestral past. The result refutes the implication from local finiteness, positive density of causal events, strict expansion, and common past to a first event. It does not refute a bounded-past premise or an additional verified permanent-record-growth assumption: neither holds here as a demonstrated physical law.

## Restricted phase classification
Within this exact closed radiation-plus-positive-Lambda family, the ever-expanding, nonsingular infinite cosmic-time past solution is necessarily critical. Proof: let a be positive, strictly expanding for all real t, C>0. Its past limit a_- exists in [0,a(t0)]. If a_-=0, near zero the C/a^2 term gives adot>=sqrt(C/2)/a, which makes the elapsed past time to zero finite, contradiction. If a_->0 the Friedmann right side F(a)=h^2 a^2-1+C/a^2 must vanish at a_-: a positive limiting F would give a nonzero lower bound on adot. A simple root accessible from above has F'(a_-)>0, so integral da/sqrt(F(a)) near the root is finite, again impossible. Necessarily F'(a_-)=0. Solving F=F'=0 gives a_-^2=1/(2h^2) and C=1/(4h^2). At criticality, the strict expanding upper branch satisfies ydot=2h(y-a_-^2), hence y=a_-^2+A exp(2ht) with A>0, and a shift in t realizes the displayed solution. This classification depends on the restricted matter content and strict global expansion and is not a general cosmic initial-state theorem.

Exact dimensionless sign polynomial: x=2h^2a^2, k=4h^2C; multiplying F by 4h^2 a^2 yields (x-1)^2+k-1. For k>1 no turning root; k<1 two simple positive roots; k=1 a double root. The critical solution is finely tuned in this family. Einstein-static backgrounds also have known instability channels (Barrow, Ellis, Maartens and Tsagas, Class Quantum Grav 20 (2003) L155, https://arxiv.org/abs/gr-qc/0302094). Instability or fine-tuning alone is not a universal exclusion theorem. The probe collision rate considered in ZD-COSMO-03 would not automatically have finite optical depth in this emergent geometry: its conserved density approaches a positive constant. No joint claim of strict entropy production with a physically derived channel is made for this emergent model.

## Boundary
An unrestricted theorem from the above classical/kinematical assumptions is refuted, not merely awaiting a proof. The existing 23 Lean-verified restricted theorems remain unaffected. A stronger physical origin theorem must impose independently motivated dynamics that excludes the infinite ancestral chains of this model and any other allowed infinite history, rather than assuming bounded ancestry or excluding a measure-zero trajectory without justification. Need not invent further lemmas until such a physical requirement is identified. Universal Zero Day relative to actual physics OPEN; new Lean build NOT_RUN; independent novelty review NOT_ESTABLISHED; repo writes 0.

## Reproducible exact checks
The following script audits finite rational parameter samples, the critical phase identity, and integer slab spacing. The parameter z is a rational surrogate for exp(2ht); no floating-point transcendental evaluation is needed. The almost-sure Poisson proof above is analytic, not a simulation. To replay, supply the previously pinned toolkit extraction as BASE and set PYTHONPATH="$BASE/toolkit/src:$BASE/toolkit/urf-ai"; run python3 verify.py "$BASE" "$R" for a fresh receipt directory R. The classifier checks submitted scope metadata only.

```python
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import sys, time, json, platform, hashlib
from research_agent_toolkit.budgets import Budget
from research_agent_toolkit.engine import evaluate, load_config
from research_agent_toolkit.receipts import SessionReceipt
from research_agent_toolkit.trace import JsonlTracer
from urf_ai.classifier import classify, REQUIRED
base,out=map(Path,sys.argv[1:])
cfg=load_config(base/"toolkit/examples/toolkit.json")
cfg["gates"]["deny_actions"] += ["modify","delete","push","merge","artifact_regeneration"]
receipt=SessionReceipt("ZD-COSMO-04","Emergent closed radiation-Lambda geometry and causal-set common-past obstruction.")
budget=Budget({"mutations":0,"geometry":50000,"slab_pairs":60000,"phase":100000})
tracer=JsonlTracer(out/"trace.jsonl")
start=time.monotonic()
def guard():
    if time.monotonic()-start>20:raise TimeoutError("INCOMPLETE")
def record(name,**data):
    receipt.verifications.append({"name":name,**data})
    print(name,json.dumps(data,sort_keys=True),flush=True)
for a,want in [("read","ALLOW"),("modify","DENY"),("push","DENY"),("theorem_claim","VERIFY")]:
    d=evaluate(cfg,a,["artifacts/zero_day_common_past_audit"])
    assert d.status==want
    receipt.decisions.append({"action":a,"status":d.status,"reasons":d.reasons})
claim={"kind":"THEOREM","claim_id":"locally-finite-common-past-positive-expansion-forces-origin","scope":{"domain":"locally finite causal-set sprinklings in classical FLRW"},"objects":{k:"present" for k in REQUIRED},"claimed_domain_exceeds_proven_domain":True}
res=classify(claim,None,b"",{},{});assert res["classification"]=="OVERCLAIMED_LEDGER"
record("URF_AI_CLASSIFICATION",**res)
hs=sorted({F(i,j) for i,j in product(range(1,7),repeat=2)})
zs=sorted({F(i,j) for i,j in product(range(1,36),repeat=2)})
with tracer.span("emergent_exact_geometry"):
    for h,z in product(hs,zs):
        guard();budget.consume("geometry")
        C=1/(4*h*h);yb=1/(2*h*h)
        y=(1+z)/(2*h*h)
        ydot=z/h;yddot=2*z
        assert y>yb>0
        assert ydot**2/(4*y)==h*h*y-1+C/y
        assert yddot/(2*y)-ydot**2/(4*y*y)==h*h-C/y**2>0
        H=ydot/(2*y)
        assert H==h*z/(1+z) and 0<H<h
        assert H**2+1/y==h*h+C/y**2
        # For past t<=0, z<=1, the scale bound a<=1/h holds.
        if z<=1: assert y<=1/h**2
        # Analytic positive Ricci and radiation term (constant scalar curvature).
        assert 6*(h*h-C/y**2+H**2+1/y)==12*h*h
record("EMERGENT_GEOMETRY",status="COMPUTATION_PASS",cases=budget.used["geometry"],H_values=len(hs),z_values=len(zs))
with tracer.span("Friedmann_phase_polynomial"):
    # x=2h^2 a^2, k=4h^2 C. Multiplying Friedmann RHS by 4h^2 a^2 gives sign polynomial.
    ks=sorted({F(i,j) for i,j in product(range(1,15),repeat=2)})
    xs=sorted({F(i,j) for i,j in product(range(1,22),repeat=2)})
    for k,x in product(ks,xs):
        guard();budget.consume("phase")
        y=x/2;C=k/4
        assert 4*y*(y-1+C/y)==(x-1)**2+k-1
        if k>1: assert (x-1)**2+k-1>0
        if k==1: assert ((x-1)**2+k-1==0)==(x==1)
        if k<1 and x==1: assert (x-1)**2+k-1<0
record("CRITICAL_PHASE_POLYNOMIAL",status="COMPUTATION_PASS",cases=budget.used["phase"])
with tracer.span("separated_past_slabs"):
    # h=1 rescaled time; each pair's gap*h is a certified lower bound on conformal gap.
    # pi<22/7; gap>=4>pi guarantees chronological comparability for any S^3 points.
    for i in range(256):
        for j in range(i+1,256):
            guard();budget.consume("slab_pairs")
            later_start=-5*i-1
            earlier_end=-5*j
            gap=later_start-earlier_end
            assert gap==5*(j-i)-1 and gap>=4>F(22,7)
record("UNIFORM_CHRONOLOGICAL_SLAB_SEPARATION",status="COMPUTATION_PASS",pairs=budget.used["slab_pairs"],slabs=256)
record("EXECUTION",python=platform.python_version(),budget=budget.used,source_hash=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
receipt.result="ANALYTIC_COMMON_PAST_COUNTERMODEL_AND_BOUNDED_EXACT_CHECKS"
receipt.boundary="No Lean build. Poisson claim is analytic almost-sure result, not numerical simulation or a solution of quantum causal-set dynamics."
receipt.write(out/"receipt.json")
print("UNIVERSAL_ZERO_DAY := OPEN")
print("REPOSITORY_WRITES := 0")

```

```text
URF_AI_CLASSIFICATION {"claim_id": "locally-finite-common-past-positive-expansion-forces-origin", "classification": "OVERCLAIMED_LEDGER", "reason": "claimed scope exceeds formal scope"}
EMERGENT_GEOMETRY {"H_values": 23, "cases": 17641, "status": "COMPUTATION_PASS", "z_values": 767}
CRITICAL_PHASE_POLYNOMIAL {"cases": 35433, "status": "COMPUTATION_PASS"}
UNIFORM_CHRONOLOGICAL_SLAB_SEPARATION {"pairs": 32640, "slabs": 256, "status": "COMPUTATION_PASS"}
EXECUTION {"budget": {"geometry": 17641, "phase": 35433, "slab_pairs": 32640}, "python": "3.12.16", "source_hash": "84ad6b30f833e16d829b841b734d4e8592e10eee218cd9222c3a00e8526b9d50"}
UNIVERSAL_ZERO_DAY := OPEN
REPOSITORY_WRITES := 0

SHA256SUMS:
84ad6b30f833e16d829b841b734d4e8592e10eee218cd9222c3a00e8526b9d50  verify.py
0433ee99d9e05860d8b961db56418e30b06a5f8d58155234a318dceb29e5aedf  audit.log
dc5761e44586c746f356500150939e8e9ee659d81c92a41315fa807733b5c6d5  receipt.json
0bd0befc2c1a0a9973c0792c6fa48383cc874a36d311a3891c0840ef8a5f656c  trace.jsonl

RECEIPT:
{
  "boundary": "No Lean build. Poisson claim is analytic almost-sure result, not numerical simulation or a solution of quantum causal-set dynamics.",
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
  "objective": "Emergent closed radiation-Lambda geometry and causal-set common-past obstruction.",
  "result": "ANALYTIC_COMMON_PAST_COUNTERMODEL_AND_BOUNDED_EXACT_CHECKS",
  "session_id": "ZD-COSMO-04",
  "verifications": [
    {
      "claim_id": "locally-finite-common-past-positive-expansion-forces-origin",
      "classification": "OVERCLAIMED_LEDGER",
      "name": "URF_AI_CLASSIFICATION",
      "reason": "claimed scope exceeds formal scope"
    },
    {
      "H_values": 23,
      "cases": 17641,
      "name": "EMERGENT_GEOMETRY",
      "status": "COMPUTATION_PASS",
      "z_values": 767
    },
    {
      "cases": 35433,
      "name": "CRITICAL_PHASE_POLYNOMIAL",
      "status": "COMPUTATION_PASS"
    },
    {
      "name": "UNIFORM_CHRONOLOGICAL_SLAB_SEPARATION",
      "pairs": 32640,
      "slabs": 256,
      "status": "COMPUTATION_PASS"
    },
    {
      "budget": {
        "geometry": 17641,
        "phase": 35433,
        "slab_pairs": 32640
      },
      "name": "EXECUTION",
      "python": "3.12.16",
      "source_hash": "84ad6b30f833e16d829b841b734d4e8592e10eee218cd9222c3a00e8526b9d50"
    }
  ]
}

```
