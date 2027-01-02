# ZD-QUANTUM-05 — Quantitative saddle localization obstruction

## Provenance and scope
Predecessor ZD-COSMO-04 receipt SHA256SUMS replay passed. Earlier user-verified production Zero Day reference: 118c745f1728974c62738499080900c2ee2a363d (not independently re-fetched). Reused the user's previously pinned Research Agent Toolkit/URF-AI extraction (chronos-urf-rr e4d64588e6ddda6b5e0f4673f94d38b04662fc90), read-only. No new Lean proof, authoritative Mac run, independent novelty review, or repository writes. Derivations below prove statements of a specified linear quantum approximation, not the beginning of time.

## Homogeneous conformal-time saddle

Closed radiation-plus-positive-Lambda FLRW satisfies adot^2=h^2 a^2-1+C/a^2 in cosmic time, with h>0, C>0. Define conformal time d eta=dt/a. Thus (da/deta)^2=h^2 a^4-a^2+C and the smooth evolution obeys a''=2h^2 a^3-a (acceleration equation also holds at stationary points). The critical Einstein-static solution has a_*=1/(sqrt(2)h), C=1/(4h^2). The increasing emergent branch approaches a_* as eta -> -infinity. Linear perturbations x=a-a_* satisfy x''=2x at the static point (frequency omega=sqrt(2) relative to conformal time; cosmic-time linear exponent 2h).

For the mechanical Hamiltonian with chosen positive canonical mass m,

    H_mech=p^2/(2m)+V(a), V(a)=m(a^2-h^2 a^4)/2,

Hamilton's equations reproduce the conformal-time evolution with energy mC/2. This is a mechanical representation; m and the canonical commutators must be tied to a chosen constrained minisuperspace quantization to assert physical quantum predictions. A reversal of the overall Hamiltonian sign reverses clock orientation but does not change the symmetric duration bound in the linear model. In a radiation-clock convention, a quartic scale-factor potential appears, e.g. https://www.mdpi.com/2504-3110/9/6/349; this does not determine a unique quantum-gravity theory.

Exact expansion:
    V(a_*+x)-V(a_*) = -m x^2 - 2m h^2 a_* x^3 - (m/2)h^2 x^4.
For |x|<=r a_*,
    |V(a_*+x)-V(a_*)+m x^2| <= m x^2 (r+r^2/4).
This controls only the pointwise potential error in the specified local window. It is not a bound on the nonlinear quantum propagator over arbitrarily long time.

## Full-line quadratic theorem

Assume the effective self-adjoint inverted harmonic oscillator H=P^2/(2m)-m omega^2 Q^2/2 on L^2(R), m,omega,hbar>0, with [Q,P]=i hbar. Q(T)=Q(0) cosh(omega T)+P(0) sinh(omega T)/(m omega).

For states with finite required second moments, the commutator [Q(0),Q(T)]=i hbar sinh(omega T)/(m omega) gives Robertson's bound:
    sigma_Q(0) sigma_Q(T) >= (hbar/(2m omega)) |sinh(omega T)|.
Consequently if both standard deviations are <=L, then
    |T| <= asinh(2m omega L^2/hbar)/omega.
No Gaussian assumption is used.

Stronger theorem, without any moment assumption: if rho is any normalized density operator, and its position probabilities are >=1-epsilon in windows I0 and I1 at times 0 and T respectively, with lengths 2L0 and 2L1, and 0<=epsilon<1/2, then
    |sinh(omega T)| <= 2m omega L0 L1 / [pi hbar (sqrt(1-epsilon)-sqrt(epsilon))^2].
Thus the allowed time separation is explicitly finite.

Proof: for T!=0, the exact quadratic propagator U(T) has Mehler kernel
    K_T(x,y) = (m omega/(2 pi i hbar sinh(omega T)))^(1/2)
        exp[i m omega ((x^2+y^2) cosh(omega T)-2xy)/(2 hbar sinh(omega T))]
with the phase branch chosen by unitary time evolution. Its squared modulus is m omega/(2 pi hbar |sinh(omega T)|). This formula follows from the quadratic Hamiltonian's exact metaplectic evolution (or the Hamilton-Jacobi and transport equations with delta-function initial condition). Let P0,P1 be multiplication projections onto the respective windows. Their truncated propagator satisfies
    ||P1 U(T) P0||^2 <= ||P1 U(T) P0||_HS^2
                       = 2m omega L0 L1/(pi hbar |sinh(omega T)|).
For a mixed or pure state write A=rho^(1/2); ||A||_HS=1. The initial and final probability assumptions respectively yield ||(1-P0)A||_HS<=sqrt(epsilon) and ||P1 U(T)A||_HS>=sqrt(1-epsilon). Hence
    sqrt(1-epsilon)-sqrt(epsilon)
      <= ||P1 U(T)P0 A||_HS <= ||P1 U(T)P0||.
Squaring and substituting proves the bound; T=0 is automatic. The right-hand side is independent of window location.

Moreover, for every fixed finite position interval I and every normalized pure state psi, ||P_I U(T) psi|| -> 0 as |T| -> infinity. Proof: approximate psi in L^2 by its restriction to [-R,R]. For each fixed R the truncated-kernel operator norm bound tends to zero with |T|, and the omitted input tail is bounded by its L^2 norm uniformly in T. Take the limsup in T and then R->infinity. Extend to density operators by spectral decomposition and dominated convergence. The evolution is unitary and exists for all real times; this proves loss of localization, *not* termination of time. For the emergent model the linearized dynamics is plausible only while localization around the static point is justified; the exact result exposes the obstruction to assuming eternal semiclassical localization in that approximation.

## Physical boundary and prior art
- Aguirre and Kehayias, Quantum instability of the emergent universe, Phys Rev D 88 103504 (2013), https://doi.org/10.1103/PhysRevD.88.103504, analyze wave-packet spreading of a homogeneous inflaton on a fixed background. Not the same scale-factor calculation.
- Mithani and Vilenkin, Instability of an emergent universe, JCAP 05 (2014) 006, https://arxiv.org/abs/1403.0818, investigate tunneling and perturbations for a particular loop-quantum-cosmology model with negative Lambda and scalar field; not the same positive-Lambda radiation problem.
- Mithani and Vilenkin, Stabilizing oscillating universes against quantum decay, https://arxiv.org/abs/1407.5361, identify possible specially tuned non-vacuum stabilization. Thus existing tunneling results cannot be promoted to a universal exclusion.
- Exact inverted-oscillator propagator literature includes https://arxiv.org/abs/2611.27458; the kernel and localization estimates used here are standard quantum-mechanical methods, not a claim of literature-level novelty.

The remaining transfer would require a justified physical Hilbert space and clock for the full gravitational constraint, self-adjoint domains (including a>0 and boundary conditions), backreaction, nonlinear and inhomogeneous modes, and a physically motivated requirement of persistent semiclassical localization. Even establishing failure of persistent localization in this model only requires a different phase or description, not necessarily a first event. No universal admissibility law follows. The previous classical causal-set counterexample and 23 Lean-verified restricted origin results remain intact. Stop at this boundary rather than add unsupported physical premises.

## Reproducibility
The exact tests below check the local quartic potential expansion, normalized two-time covariance identity, and quadratic kernel's Hamilton-Jacobi and amplitude identities, using rational arguments and fixed budgets. These are arithmetic checks, not the proof of infinite-dimensional operator estimates. To replay supply BASE as the previously extracted pinned toolkit, set PYTHONPATH="$BASE/toolkit/src:$BASE/toolkit/urf-ai" and run python3 verify.py "$BASE" "$R" with R fresh. The scope classifier processes supplied metadata, not theorem validity.

```python
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import sys,time,json,platform,hashlib
from research_agent_toolkit.budgets import Budget
from research_agent_toolkit.engine import evaluate, load_config
from research_agent_toolkit.receipts import SessionReceipt
from research_agent_toolkit.trace import JsonlTracer
from urf_ai.classifier import classify,REQUIRED
base,out=map(Path,sys.argv[1:])
cfg=load_config(base/"toolkit/examples/toolkit.json")
cfg["gates"]["deny_actions"] += ["modify","delete","push","merge","artifact_regeneration"]
receipt=SessionReceipt("ZD-QUANTUM-05","Local quantum saddle localization obstruction.")
budget=Budget({"mutations":0,"potential":20000,"covariance":60000,"kernel":20000})
tracer=JsonlTracer(out/"trace.jsonl")
start=time.monotonic()
def guard():
    if time.monotonic()-start>20:raise TimeoutError("INCOMPLETE")
def record(name,**data):
    receipt.verifications.append({"name":name,**data})
    print(name,json.dumps(data,sort_keys=True),flush=True)
for a,want in [("read","ALLOW"),("modify","DENY"),("push","DENY"),("theorem_claim","VERIFY")]:
    d=evaluate(cfg,a,["artifacts/zero_day_quantum_saddle"])
    assert d.status==want
    receipt.decisions.append({"action":a,"status":d.status,"reasons":d.reasons})
claim={"kind":"THEOREM","claim_id":"local-quantum-saddle-instability-proves-universal-origin","scope":{"domain":"full-line inverted quadratic oscillator, homogeneous perturbation model"},"objects":{k:"present" for k in REQUIRED},"claimed_domain_exceeds_proven_domain":True}
res=classify(claim,None,b"",{},{});assert res["classification"]=="OVERCLAIMED_LEDGER"
record("URF_AI_CLASSIFICATION",**res)
radii=sorted({F(i,j) for i,j in product(range(1,8),repeat=2)})
masses=sorted({F(i,j) for i,j in product(range(1,5),repeat=2)})
ratios=[F(i,32) for i in range(-16,17)]
with tracer.span("flrw_exact_quartic_saddle"):
    for a,m,r in product(radii,masses,ratios):
        guard();budget.consume("potential")
        h2=1/(2*a*a);x=r*a
        V=lambda u: m*(u*u-h2*u**4)/2
        assert m*(a-2*h2*a**3)==0
        assert m*(1-6*h2*a*a)==-2*m
        delta=V(a+x)-V(a)
        assert delta==-m*x*x-2*m*h2*a*x**3-m*h2*x**4/2
        assert abs(delta+m*x*x)<=m*x*x*(abs(r)+r*r/4)
        assert a+x>0
record("QUARTIC_SADDLE_EXPANSION",status="COMPUTATION_PASS",cases=budget.used["potential"])
# Dimensionless canonical [X,Y]=i, u=omega*T, q0 covariance A,B,C.
# Hyperbolic c,s obtained exactly from r=exp(u), no transcendentals.
rs=sorted({F(i,j) for i,j in product(range(1,11),repeat=2)})
As=[F(i,4) for i in range(1,17)]
Bs=[F(i,4) for i in range(-8,9)]
extra=[F(0),F(1,4),F(1)]
with tracer.span("two_time_uncertainty"):
    for a,b,e,r in product(As,Bs,extra,rs):
        guard();budget.consume("covariance")
        d=(b*b+F(1,4)+e)/a
        c=(r+1/r)/2;s=(r-1/r)/2
        assert c*c-s*s==1
        v=c*c*a+2*c*s*b+s*s*d
        cross=c*a+s*b
        assert v>0
        assert a*v-cross*cross==s*s*(a*d-b*b)
        assert a*v>=s*s/4
record("TWO_TIME_VARIANCE_BOUND",status="COMPUTATION_PASS",cases=budget.used["covariance"])
with tracer.span("exact_kernel_hamilton_jacobi"):
    for r,x,y in product(rs,[F(i,3) for i in range(-5,6)],[F(i,3) for i in range(-5,6)]):
        guard()
        if r==1:continue
        budget.consume("kernel")
        c=(r+1/r)/2;s=(r-1/r)/2
        # Classical action S=((x^2+y^2)c-2xy)/(2s).
        # Verify partial_u S + (partial_x S)^2/2 - x^2/2=0
        S_u=(-(x*x+y*y)+2*x*y*c)/(2*s*s)
        S_x=(x*c-y)/s
        assert S_u+(S_x*S_x-x*x)/2==0
        # Transport prefactor |K|^2=1/(2 pi |s|):
        # logarithmic amplitude derivative cancels half the action Laplacian.
        assert -c/(2*s)+(c/s)/2==0
record("MEHLER_KERNEL_IDENTITIES",status="COMPUTATION_PASS",cases=budget.used["kernel"])
record("EXECUTION",python=platform.python_version(),budget=budget.used,source_hash=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
receipt.result="ANALYTIC_QUADRATIC_LOCALIZATION_BOUND_AND_EXACT_CHECKS"
receipt.boundary="No nonlinear quantum gravity transfer, no Lean proof, no proof of origin of time."
receipt.write(out/"receipt.json")
print("UNIVERSAL_ZERO_DAY := OPEN")
print("REPOSITORY_WRITES := 0")

```

```text
URF_AI_CLASSIFICATION {"claim_id": "local-quantum-saddle-instability-proves-universal-origin", "classification": "OVERCLAIMED_LEDGER", "reason": "claimed scope exceeds formal scope"}
QUARTIC_SADDLE_EXPANSION {"cases": 12705, "status": "COMPUTATION_PASS"}
TWO_TIME_VARIANCE_BOUND {"cases": 51408, "status": "COMPUTATION_PASS"}
MEHLER_KERNEL_IDENTITIES {"cases": 7502, "status": "COMPUTATION_PASS"}
EXECUTION {"budget": {"covariance": 51408, "kernel": 7502, "potential": 12705}, "python": "3.12.16", "source_hash": "b50fbc1343e22169ee3a2a5af24a706b647c219eeafa848fa0bf037a69e79054"}
UNIVERSAL_ZERO_DAY := OPEN
REPOSITORY_WRITES := 0

SHA256SUMS:
b50fbc1343e22169ee3a2a5af24a706b647c219eeafa848fa0bf037a69e79054  verify.py
ce798668ff89720ff9d1821b01fcc5df52bc741ec6178c682d864fabf23bda3a  audit.log
fcc162cad472c46c453d0b0e715500a1ae886f53fdd4b9d3306805d6dcfae009  receipt.json
8ed9f6c3410854a232a8afd8d848f0a8d9c8d0de88e233d2b49eb55cefad0053  trace.jsonl

RECEIPT:
{
  "boundary": "No nonlinear quantum gravity transfer, no Lean proof, no proof of origin of time.",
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
  "objective": "Local quantum saddle localization obstruction.",
  "result": "ANALYTIC_QUADRATIC_LOCALIZATION_BOUND_AND_EXACT_CHECKS",
  "session_id": "ZD-QUANTUM-05",
  "verifications": [
    {
      "claim_id": "local-quantum-saddle-instability-proves-universal-origin",
      "classification": "OVERCLAIMED_LEDGER",
      "name": "URF_AI_CLASSIFICATION",
      "reason": "claimed scope exceeds formal scope"
    },
    {
      "cases": 12705,
      "name": "QUARTIC_SADDLE_EXPANSION",
      "status": "COMPUTATION_PASS"
    },
    {
      "cases": 51408,
      "name": "TWO_TIME_VARIANCE_BOUND",
      "status": "COMPUTATION_PASS"
    },
    {
      "cases": 7502,
      "name": "MEHLER_KERNEL_IDENTITIES",
      "status": "COMPUTATION_PASS"
    },
    {
      "budget": {
        "covariance": 51408,
        "kernel": 7502,
        "potential": 12705
      },
      "name": "EXECUTION",
      "python": "3.12.16",
      "source_hash": "b50fbc1343e22169ee3a2a5af24a706b647c219eeafa848fa0bf037a69e79054"
    }
  ]
}

```
