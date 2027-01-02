# ZD-QUANTUM-06 — Full quartic recurrence obstructs a global localization bound

## Provenance and scope
Predecessor ZD-QUANTUM-05 receipt SHA256SUMS replay passed. Earlier user-verified production Zero Day reference 118c745f1728974c62738499080900c2ee2a363d (not re-fetched). Reused read-only Research Agent Toolkit and URF-AI extraction previously pinned to chronos-urf-rr e4d64588e6ddda6b5e0f4673f94d38b04662fc90. Analytic operator-theoretic argument plus exact rational algebra checks, no numerical spectral certification, Mac run, fresh Lean proof, independent novelty review or repository writes.

## Exact radiation-clock mechanical quantization
Consider the specified half-line Hamiltonian
    H = -(hbar^2/(2m)) d^2/da^2 + V(a),
    V(a)=m(a^2-h^2 a^4)/2, a>0, m,h,hbar>0.
This mechanical conformal-clock realization reproduces the preceding closed radiation-plus-positive-Lambda Friedmann equation, with a'=da/deta, p=m a', conserved energy E=m C/2, and critical scale b=1/(sqrt(2)h). The saddle energy E_*=V(b)=m/(8h^2) is positive. The identity
    E_* - V(a) = (m h^2/2)(a^2-b^2)^2
holds exactly. Quantization, factor ordering and boundary conditions are choices; this is not a derivation of physical quantum gravity. Dirichlet at a=0 is used as one admissible separated condition; infinity will require an additional boundary condition.

## Limit-circle at infinity
For any fixed complex spectral parameter z, the equation H psi=z psi on a>b can be written psi''+(p(a)^2+delta)psi=0, where
    p(a)=k(a^2-b^2), k=m h/hbar>0,
    delta=2m(z-E_*)/hbar^2.
On a>=2b, define s by ds/da=p(a) and psi=p^(-1/2)u(s). Direct differentiation gives
    u_ss+(1+r)u=0,
    r=delta/p^2+3p'^2/(4p^4)-p''/(2p^3).
Here the real derivative correction r0=3p'^2/(4p^4)-p''/(2p^3) equals k^2(2a^2+b^2)/p^4. As p>=3k a^2/4, we have
    0<=p r0<=16/(3 k a^4),
    |delta|/p<=4|delta|/(3 k a^2).
Thus integral |r| ds < infinity. For complex u, set W=|u|^2+|u_s|^2. Differentiating and using u_ss=-u-r u yields W'=-2 Re(conj(u_s) r u) <= |r| W. Gronwall bounds W uniformly in s. This gives |psi|^2<=const/p=O(a^(-2)), so all solutions are square integrable at infinity, including for nonreal z. By Weyl endpoint classification, infinity is limit-circle. Zero is regular. A real separated self-adjoint condition at infinity is necessary in addition to a separated condition at zero. No unique extension has been derived from the physical problem.

## Compact resolvent
For any separated self-adjoint realization with these endpoints, choose z nonreal, and choose nonzero left and right solutions u_z,v_z satisfying their respective boundary conditions. Both lie in L^2 on the whole interval by the preceding proof and regularity near zero. Their Wronskian is nonzero (a nonreal eigenvalue would contradict self-adjointness). The Green kernel is a constant times u_z(min(a,c))v_z(max(a,c)). Its squared integral is bounded by 2 times the squared constant times ||u_z||_2^2||v_z||_2^2, finite. Thus the resolvent is Hilbert-Schmidt and compact. The self-adjoint Hamiltonian has pure discrete spectrum and an orthonormal eigenbasis, though it need not be bounded below. This is standard limit-circle spectral theory; see https://diana.mat.univie.ac.at/~gerald/students/eckhardt_diss.pdf , Corollary 8.2. The instability and extension ambiguity of negative quartic Schrödinger operators are also discussed in https://www.uni-ulm.de/fileadmin/website_uni_ulm/mawi.inst.020/fackler/SS15/qm/lnotes_mathematical_found_qm_temp.pdf , Example 2.4.8.

## Recurrence, and failure of the global two-time bound
For every normalized state psi in the Hilbert space, U(t)psi=exp(-iHt/hbar)psi evolves unitarily for all real t. Its orbit is precompact: truncate its eigenbasis expansion with arbitrarily small norm tail, uniformly in t; the remaining vector lies on a finite-dimensional compact torus. Take a convergent subsequence of U(n)psi, n positive integers. Thin the subsequence so successive index gaps diverge. Unitarity gives ||U(n_(j+1)-n_j)psi-psi|| ->0; taking the negative differences gives past recurrence as well. This is the usual quantum recurrence mechanism (Bocchieri and Loinger, Phys Rev 107, 337 (1957), https://doi.org/10.1103/PhysRev.107.337).

In particular take any smooth normalized initial wavefunction supported in a finite interval I around b within (0,infinity). For arbitrarily large past time separations, its probability of being in I again approaches 1. Thus no finite universal two-time concentration duration bound of ZD-QUANTUM-05's kind holds for these exact quartic realizations, despite its validity for the full-line inverted *quadratic* Hamiltonian. This is a two-time recurrence result; it does not guarantee localization continuously between returns.

Even an imposed positive-energy spectral restriction does not eliminate this two-time counterargument for general states. For smooth normalized chi supported in I, let psi_K=exp(i K a) chi(a), E_K=hbar^2 K^2/(2m). Then ||(H-E_K)psi_K||=O(K+1) as K->infinity, by differentiation with chi fixed and V bounded on its support. The spectral theorem implies ||1_{(-infinity,0]}(H)psi_K|| <= ||(H-E_K)psi_K||/E_K ->0. The normalized positive-energy projection of psi_K approaches psi_K in norm, hence its initial localization probability in I approaches one. Its recurrence within the positive-energy spectral subspace restores arbitrary near-localization at arbitrarily large time gaps. These high-momentum test states are not claimed to be near-saddle semiclassical states at critical radiation energy.

There is also a boundary-tuned stationary state at E_*: solve H phi=E_* phi with real phi(0)=0, phi'(0)=1. It lies in L^2, and the separated real boundary condition at infinity given by the limiting Wronskian with phi equal to zero includes phi in the self-adjoint domain. This is an eigenfunction at positive E_*. Its stationary probability distribution need not be highly concentrated around b; no claim of an eternally semiclassical near-saddle state follows without further argument.

## Physical limitation and hard stop
The exact spectrum and recurrence depend on the specified global self-adjoint realization of the reduced mechanical conformal-clock model. In particular an infinity boundary condition determines how the unitary evolution continues beyond what can be a finite conformal-clock endpoint in the classical expanding solution. It is not observationally or fundamentally established that such a realization describes the whole universe, nor that its recurrent events imply an infinite physical proper-time past. This obstructs simply transferring the quadratic localization estimate to the nonlinear quantization. Related prior art on the dependence of quantum-cosmological singularity resolution on the internal clock: Gielen and Menendez-Pidal, Class Quantum Grav 37 (2020) 205018, https://arxiv.org/abs/2005.05357.

The remaining requirement is a physically fixed quantum dynamics, clock and global admissibility criterion excluding all arbitrarily long histories; loss of localization of one approximation or selecting an extension by fiat is not such a criterion. Restricted 23 Lean results remain intact; universal Zero Day OPEN. New Lean verification NOT_RUN. Novelty NOT_ESTABLISHED. No further conditional expansions justified absent a physical theory that supplies this missing criterion.

## Reproducible exact audit
The script checks exact factorization and pointwise integrable tail bounds for rational sampled parameters. The infinite-dimensional operator proof above is analytic, not a finite-grid extrapolation. To reproduce, supply BASE as the previously pinned toolkit extraction, set PYTHONPATH="$BASE/toolkit/src:$BASE/toolkit/urf-ai", and run python3 verify.py "$BASE" "$R" with a fresh receipt directory R. The classifier checks supplied scope metadata, not theorem validity.

```python
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import sys,time,json,platform,hashlib
from research_agent_toolkit.budgets import Budget
from research_agent_toolkit.engine import evaluate,load_config
from research_agent_toolkit.receipts import SessionReceipt
from research_agent_toolkit.trace import JsonlTracer
from urf_ai.classifier import classify,REQUIRED
base,out=map(Path,sys.argv[1:])
cfg=load_config(base/"toolkit/examples/toolkit.json")
cfg["gates"]["deny_actions"]+=["modify","delete","push","merge","artifact_regeneration"]
receipt=SessionReceipt("ZD-QUANTUM-06","Quartic Sturm-Liouville endpoint and recurrence obstruction.")
budget=Budget({"mutations":0,"factorization":40000,"tail_bounds":40000})
tracer=JsonlTracer(out/"trace.jsonl")
start=time.monotonic()
def guard():
    if time.monotonic()-start>20:raise TimeoutError("INCOMPLETE")
def record(name,**data):
    receipt.verifications.append({"name":name,**data})
    print(name,json.dumps(data,sort_keys=True),flush=True)
for a,want in [("read","ALLOW"),("modify","DENY"),("push","DENY"),("theorem_claim","VERIFY")]:
    d=evaluate(cfg,a,["artifacts/zero_day_quartic_recurrence"])
    assert d.status==want
    receipt.decisions.append({"action":a,"status":d.status,"reasons":d.reasons})
claim={"kind":"THEOREM","claim_id":"quadratic-localization-bound-transfers-to-unrestricted-quartic-quantization","scope":{"domain":"specified self-adjoint half-line quartic radiation-clock mechanical quantization"},"objects":{k:"present" for k in REQUIRED},"claimed_domain_exceeds_proven_domain":True}
res=classify(claim,None,b"",{},{});assert res["classification"]=="OVERCLAIMED_LEDGER"
record("URF_AI_CLASSIFICATION",**res)
bs=sorted({F(i,j) for i,j in product(range(1,7),repeat=2)})
ks=sorted({F(i,j) for i,j in product(range(1,5),repeat=2)})
ratios=[F(i,8) for i in range(16,113)]
with tracer.span("saddle_factorization_and_tail_bound"):
    for b,k,r in product(bs,ks,ratios):
        guard();budget.consume("factorization");budget.consume("tail_bounds")
        a=r*b
        h2=1/(2*b*b)
        V=lambda x:(x*x-h2*x**4)/2
        assert V(b)-V(a)==h2*(a*a-b*b)**2/2
        p=k*(a*a-b*b)
        dp=2*k*a;ddp=2*k
        assert p>=F(3,4)*k*a*a>0
        # Liouville normal form correction integrated in s, ds = p da.
        q=3*dp*dp/(4*p**4)-ddp/(2*p**3)
        assert q==k*k*(2*a*a+b*b)/p**4
        assert 0<=p*q<=F(16,3)/(k*a**4)
        # Coefficient of arbitrary complex spectral shift magnitude |delta|.
        assert 1/p<=F(4,3)/(k*a*a)
record("QUARTIC_CRITICAL_ENERGY_FACTORIZATION",status="COMPUTATION_PASS",cases=budget.used["factorization"])
record("LIOUVILLE_INTEGRABLE_TAIL_BOUNDS",status="COMPUTATION_PASS",cases=budget.used["tail_bounds"])
record("EXECUTION",python=platform.python_version(),budget=budget.used,source_hash=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
receipt.result="ANALYTIC_LIMIT_CIRCLE_COMPACT_RESOLVENT_RECURRENCE_AND_EXACT_CHECKS"
receipt.boundary="No spectral discretization or numerical eigenvalue certification. Physical self-adjoint extension and clock not uniquely derived. No Lean build or universal time-origin proof."
receipt.write(out/"receipt.json")
print("UNIVERSAL_ZERO_DAY := OPEN")
print("REPOSITORY_WRITES := 0")

```

```text
URF_AI_CLASSIFICATION {"claim_id": "quadratic-localization-bound-transfers-to-unrestricted-quartic-quantization", "classification": "OVERCLAIMED_LEDGER", "reason": "claimed scope exceeds formal scope"}
QUARTIC_CRITICAL_ENERGY_FACTORIZATION {"cases": 24541, "status": "COMPUTATION_PASS"}
LIOUVILLE_INTEGRABLE_TAIL_BOUNDS {"cases": 24541, "status": "COMPUTATION_PASS"}
EXECUTION {"budget": {"factorization": 24541, "tail_bounds": 24541}, "python": "3.12.16", "source_hash": "745ecc0564c255c522d3c2f0d61e1e37fe57d8a5cd7b1a9856d1f956241d234f"}
UNIVERSAL_ZERO_DAY := OPEN
REPOSITORY_WRITES := 0

SHA256SUMS:
745ecc0564c255c522d3c2f0d61e1e37fe57d8a5cd7b1a9856d1f956241d234f  verify.py
e6bac1d453a3bff32ab9a8548db5065cfcaea8683c4ae5feb30819976ecdd1a9  audit.log
edbf0eaad63c1b7e1d46058d03d390d38b4275c2b54b2d17af3ce3f0986381b2  receipt.json
422f3c2231854e28de8147e9b68d04f0e7b33c1610465daf518db939399c2316  trace.jsonl

RECEIPT:
{
  "boundary": "No spectral discretization or numerical eigenvalue certification. Physical self-adjoint extension and clock not uniquely derived. No Lean build or universal time-origin proof.",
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
  "objective": "Quartic Sturm-Liouville endpoint and recurrence obstruction.",
  "result": "ANALYTIC_LIMIT_CIRCLE_COMPACT_RESOLVENT_RECURRENCE_AND_EXACT_CHECKS",
  "session_id": "ZD-QUANTUM-06",
  "verifications": [
    {
      "claim_id": "quadratic-localization-bound-transfers-to-unrestricted-quartic-quantization",
      "classification": "OVERCLAIMED_LEDGER",
      "name": "URF_AI_CLASSIFICATION",
      "reason": "claimed scope exceeds formal scope"
    },
    {
      "cases": 24541,
      "name": "QUARTIC_CRITICAL_ENERGY_FACTORIZATION",
      "status": "COMPUTATION_PASS"
    },
    {
      "cases": 24541,
      "name": "LIOUVILLE_INTEGRABLE_TAIL_BOUNDS",
      "status": "COMPUTATION_PASS"
    },
    {
      "budget": {
        "factorization": 24541,
        "tail_bounds": 24541
      },
      "name": "EXECUTION",
      "python": "3.12.16",
      "source_hash": "745ecc0564c255c522d3c2f0d61e1e37fe57d8a5cd7b1a9856d1f956241d234f"
    }
  ]
}

```
