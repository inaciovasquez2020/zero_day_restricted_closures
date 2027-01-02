# ZD-QUANTUM-02 — Mixing, backward extendibility and model-specific origin

## Scope and provenance
Zero Day source checkpoint 118c745f1728974c62738499080900c2ee2a363d; prior authenticated Research Agent Toolkit source e4d64588e6ddda6b5e0f4673f94d38b04662fc90, reused read-only from the preceding audit. Existing Lean source hashes matched the previously verified hashes. New mathematical arguments are analytic, not newly Lean-verified. No authoritative Mac build, independent review, originality certification, repository modification, or publication.

## Exact criterion for a fixed finite-dimensional quantum channel
Let D be the compact set of density matrices on a finite-dimensional Hilbert space and T a fixed completely positive trace-preserving linear map. Define K_n=T^n(D), K=intersection over n>=0 of K_n. The sets are nested nonempty compact sets. A state rho has an n-step admissible past precisely when rho belongs to K_n. Thus it has bounded past precisely when rho is outside K; this is a statement about preimages under the same channel, not retrodictive probability under unknown preparations.

Let E be the peripheral spectral subspace (span of eigenoperators of T with eigenvalues of modulus 1). Then K=D intersect E. Proof: T is power bounded in trace norm on Hermitian matrices by positivity and trace preservation (decompose into positive and negative parts). Splitting an arbitrary complex matrix into Hermitian and anti-Hermitian parts gives power boundedness on the complex operator space as well. Consequently all eigenvalues have modulus <=1, and Jordan blocks for modulus-one eigenvalues are size one. Let Q be the spectral projector to the complementary stable subspace. For any a strictly between the stable spectral radius and 1 (when stable subspace is zero the assertion is trivial), finite-dimensional Jordan-form estimates give a constant C with ||Q T^n|| <= C a^n in a fixed norm. If rho=T^n(sigma_n) for every n, density matrices sigma_n are uniformly bounded, so Q rho=0. Conversely, for rho in D intersect E, simultaneous recurrence of finitely many unit-circle eigenvalues supplies a sequence of positive integers n_j tending to infinity with T^{n_j}|E tending to the identity. For every m>=0, T^{n_j-m}(rho) tends to (T|E)^(-m)(rho). All sufficiently late terms are density matrices; closedness of D makes the limit a density matrix. These inverse iterates give a consistent infinite history. Hence K=D intersect E. If rho is outside E, ||Q rho||>0, and a bound on Q T^n over density matrices yields a quantitative logarithmic upper limit on admissible step count.

Finite dimension, fixed map, and non-peripheral present state are essential. The spectral characterization uses standard quantum-channel asymptotic theory and finite-dimensional linear algebra. No claim of new literature-level originality is made. The derived backward-extendibility interpretation is the bridge to Zero Day.

## Uniform mixing bound
If for every density matrix x, ||T^n(x)-sigma||_1 <= C q^n for q in (0,1), and the observed rho has delta=||rho-sigma||_1>0, an n-step admissible past forces delta<=C q^n and n<=log(C/delta)/log(1/q). No uniform entropy increment is needed. Equilibrium itself has an infinite stationary history. For the positive-iterate relation on non-peripheral states, each relation edge consumes at least one channel step, giving the Lean bounded-past premise pointwise. For a given non-peripheral rho, its finite-depth ancestral domain under an injective fixed channel has a unique earliest admissible state: all preimages are unique, shorter preimages lie on the longest preimage chain, and the positive-iterate relation satisfies common past on this ancestral domain. Without injectivity, uniqueness is not implied; a classical deterministic channel e0,e1 -> e2 -> e3 -> e3 supplies two roots for e2.

## Exact depolarizing example
T_q(rho)=q rho+(1-q)I/d for 0<q<1. Its inverse n-step candidate is I/d+q^(-n)(rho-I/d). It is Hermitian trace-one, and its least eigenvalue is 1/d+q^(-n)(lambda_min(rho)-1/d). Put delta=1-d lambda_min(rho). For rho != I/d this has 0<delta<=1. The inverse is a density matrix exactly if q^n>=delta. Thus the exact deepest admissible past is floor(log(delta)/log(q)); when delta=0, all pasts are admissible along the stationary trajectory. The earliest valid preimage is unique for q>0. Example: d=2, eigenvalues (15/32,17/32), q=1/2, delta=1/16, n_max=4; the fourth predecessor is pure, the fifth is not positive. The continuous semigroup q=e^(-gamma t) gives exact maximal backwards duration gamma^(-1)log(1/delta), not a bounded arbitrary-subdivision chain. This only proves the limit of the assumed channel's validity along that state history. It does not prove the beginning of the physical system, its environment, or spacetime.

## Counterexample: strict dissipation at each step does not force a beginning
For k>=1, let the channel from time -k to -(k-1) be depolarizing with q_k=(1+2^(-k))/(1+2^(-(k-1))). Every q_k is strictly between 0 and 1, while product_{k=1..N} q_k=(1+2^(-N))/2 tends to 1/2. Take qubit states with Bloch vector b_t Z, b_0=1/4 and b_{-N}=(1/2)/(1+2^(-N)). Every past bias is in (0,1/2), hence every state is a valid full-rank state, and q_k b_{-k}=b_{-(k-1)}. The nonstationary infinite past is physically admissible for the specified time-dependent reduced channels, with entropy strictly increasing at every forward step. No fixed positive entropy gain exists. This family refutes the implication "strict per-step dissipation -> finite past" and is not evidence about actual cosmology.

More generally, along channels sharing an invariant sigma with trace-norm contractions q_i, delta_0<=C product q_i. An endpoint with delta_0>0 excludes any history whose cumulative contraction sum_{i} -log(q_i) diverges. To deduce a uniform finite bound on all admissible discrete histories, the cumulative contraction must diverge uniformly over histories as length grows (not just individually on infinite histories absent compactness). On continuous histories, an analogous integrable bound yields duration, not event count. The required physics would be a derivation of such a cumulative dissipation law for the relevant globally exhaustive degrees of freedom, not a postulated channel. Closed unitary dynamics do not yield it; a stationary state is another obstruction. Non-Markovian correlations, changing environments, recurrent sectors, and observational coarse-graining must be addressed.

## Primary literature and related prior art
- Amato, Facchi, Konderak: Asymptotics of quantum channels, https://arxiv.org/abs/2210.17513
- Albert: Asymptotics of quantum channels: conserved quantities, an adiabatic limit, and matrix product states, https://arxiv.org/abs/1803.00109
- Kastoryano and Temme: Quantum logarithmic Sobolev inequalities and rapid mixing, https://arxiv.org/abs/1207.3261
- Borde, Guth, Vilenkin: Inflationary spacetimes are not past-complete, https://arxiv.org/abs/gr-qc/0110012 (comparison only; no identification of mixing rate with expansion).
- Independent novelty review NOT_ESTABLISHED.

## Validation
Exact rational spectra (including all ordered nonuniform compositions of 16 for dimensions 2--5 and four q values), off-diagonal qubit Bloch grid (denominator 8), finite-function image core (all maps on 1--5 states), and time-dependent counterexample calculations ran through the user's read-only toolkit. The classifier denies a universal-origin overclaim and refuses an authenticated proof status without a proof object. These checks are bounded and not independent proof verification. Direct inverse tests used exact Fraction arithmetic. Resource guards: 30-second cooperative time limit; hard case and inverse-step counts. No repo mutations.

Weakest open physical target: an independently grounded universally applicable cumulative mixing law, a verified non-peripheral present state, and a causal interpretation of the channel steps. Universal Zero Day OPEN. New Lean build NOT_RUN.

## Execution log

```text
URF_AI_CLASSIFICATION {"claim_id": "quantum-mixing-implies-universal-origin", "classification": "OVERCLAIMED_LEDGER", "reason": "claimed scope exceeds formal scope"}
URF_AI_CLASSIFICATION {"claim_id": "peripheral-core-analytic", "classification": "INCOMPLETE_LEDGER", "reason": "MissingProofObject"}
DEPOLARIZING_SPECTRA {"contraction": ["1/2", "2/3", "3/4", "4/5"], "counts": {"2": 64, "3": 612, "4": 3872, "5": 19380}, "fixed_spectra": 2, "grid_denominator": 16, "max_depth": 12, "status": "COMPUTATION_PASS", "total": 23928}
QUBIT_BLOCH {"cases": 8432, "fixed_points": 1, "grid_denominator": 8, "max_depth": 9, "status": "COMPUTATION_PASS"}
FINITE_FUNCTION_CORE {"maps": 3413, "max_states": 5, "status": "COMPUTATION_PASS", "vertices": 16739}
NONUNIFORM_MIXING_COUNTEREXAMPLE {"analytic_product_limit": "1/2", "past_bias_limit": "1/2", "present_bias": "1/4", "status": "COMPUTATION_PASS", "steps": 256}
NONINJECTIVE_MULTIPLE_ROOTS {"map": [2, 2, 3, 3], "roots": [0, 1], "status": "COMPUTATION_PASS", "target": 2}
EXECUTION {"budget": {"bloch": 8432, "inverse_steps": 44516, "maps": 3413, "spectra": 23928, "varying": 256}, "python": "3.12.16", "source_hash": "1bbac16f23fc1e13288249affc045e5753dc19e1b07bdb382bb9297b0942e438"}
REPOSITORY_WRITES := 0
UNIVERSAL_ZERO_DAY := OPEN
```

## Raw toolkit receipt

```json
{
  "boundary": "New Lean formalization NOT_RUN. No physical derivation of universal mixing law, no global origin, no independent review. Classifier receives supplied claim metadata.",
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
  "objective": "Audit mixing-based backward extendibility; no repository changes.",
  "result": "CONDITIONAL_ANALYTIC_BRIDGE_AND_BOUNDED_EXACT_CHECKS",
  "session_id": "ZD-QUANTUM-02",
  "verifications": [
    {
      "claim_id": "quantum-mixing-implies-universal-origin",
      "classification": "OVERCLAIMED_LEDGER",
      "name": "URF_AI_CLASSIFICATION",
      "reason": "claimed scope exceeds formal scope"
    },
    {
      "claim_id": "peripheral-core-analytic",
      "classification": "INCOMPLETE_LEDGER",
      "name": "URF_AI_CLASSIFICATION",
      "reason": "MissingProofObject"
    },
    {
      "contraction": [
        "1/2",
        "2/3",
        "3/4",
        "4/5"
      ],
      "counts": {
        "2": 64,
        "3": 612,
        "4": 3872,
        "5": 19380
      },
      "fixed_spectra": 2,
      "grid_denominator": 16,
      "max_depth": 12,
      "name": "DEPOLARIZING_SPECTRA",
      "status": "COMPUTATION_PASS",
      "total": 23928
    },
    {
      "cases": 8432,
      "fixed_points": 1,
      "grid_denominator": 8,
      "max_depth": 9,
      "name": "QUBIT_BLOCH",
      "status": "COMPUTATION_PASS"
    },
    {
      "maps": 3413,
      "max_states": 5,
      "name": "FINITE_FUNCTION_CORE",
      "status": "COMPUTATION_PASS",
      "vertices": 16739
    },
    {
      "analytic_product_limit": "1/2",
      "name": "NONUNIFORM_MIXING_COUNTEREXAMPLE",
      "past_bias_limit": "1/2",
      "present_bias": "1/4",
      "status": "COMPUTATION_PASS",
      "steps": 256
    },
    {
      "map": [
        2,
        2,
        3,
        3
      ],
      "name": "NONINJECTIVE_MULTIPLE_ROOTS",
      "roots": [
        0,
        1
      ],
      "status": "COMPUTATION_PASS",
      "target": 2
    },
    {
      "budget": {
        "bloch": 8432,
        "inverse_steps": 44516,
        "maps": 3413,
        "spectra": 23928,
        "varying": 256
      },
      "name": "EXECUTION",
      "python": "3.12.16",
      "source_hash": "1bbac16f23fc1e13288249affc045e5753dc19e1b07bdb382bb9297b0942e438"
    }
  ]
}
```

## Exact replay source (requires previously authenticated toolkit on PYTHONPATH)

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

base, out = map(Path,sys.argv[1:])
cfg=load_config(base/"toolkit/examples/toolkit.json")
cfg["gates"]["deny_actions"] += ["modify","delete","push","merge","artifact_regeneration"]
receipt=SessionReceipt("ZD-QUANTUM-02","Audit mixing-based backward extendibility; no repository changes.")
budget=Budget({"mutations":0,"spectra":24000,"bloch":10000,"inverse_steps":400000,"maps":3500,"varying":256})
tracer=JsonlTracer(out/"trace.jsonl")
start=time.monotonic()
def guard():
    if time.monotonic()-start>30: raise TimeoutError("INCOMPLETE")
def record(name,**data):
    receipt.verifications.append({"name":name,**data})
    print(name,json.dumps(data,sort_keys=True),flush=True)
for action,want in [("read","ALLOW"),("modify","DENY"),("push","DENY"),("theorem_claim","VERIFY")]:
    d=evaluate(cfg,action,["artifacts/zero_day_quantum_audit"])
    assert d.status==want
    receipt.decisions.append({"action":action,"status":d.status,"reasons":d.reasons})
for metadata,want in [({"claim_id":"quantum-mixing-implies-universal-origin","claimed_domain_exceeds_proven_domain":True},"OVERCLAIMED_LEDGER"),({"claim_id":"peripheral-core-analytic","missing_proof_object":True},"INCOMPLETE_LEDGER")]:
    claim={"kind":"THEOREM","scope":{"domain":"finite-dimensional fixed quantum channels"},"objects":{k:"present" for k in REQUIRED},**metadata}
    result=classify(claim,None,b"",{},{});assert result["classification"]==want
    record("URF_AI_CLASSIFICATION",**result)
qs=[F(1,2),F(2,3),F(3,4),F(4,5)]
def compositions(n,d):
    if d==1: yield (n,);return
    for i in range(n+1):
        for tail in compositions(n-i,d-1):yield (i,)+tail
def predicted(delta,q):
    assert 0<delta<=1
    k=0; a=F(1)
    while a*q>=delta:
        k+=1;a*=q
        assert k<256
    return k
with tracer.span("depolarizing_all_rational_spectra"):
    counts={};depths=[];fixed=0
    for dim in range(2,6):
        center=F(1,dim);count=0
        for bins in compositions(16,dim):
            guard()
            eigen=tuple(F(x,16) for x in bins)
            delta=1-dim*min(eigen)
            if delta==0: fixed+=1;continue
            for q in qs:
                budget.consume("spectra");count+=1
                target=predicted(delta,q)
                x=eigen;n=0
                # Direct affine inversion, including first failed predecessor.
                while True:
                    budget.consume("inverse_steps")
                    prev=tuple(center+(v-center)/q for v in x)
                    assert sum(prev)==1
                    assert tuple(q*v+(1-q)*center for v in prev)==x
                    if min(prev)<0:break
                    assert max(prev)<=1
                    x=prev;n+=1
                    assert n<256
                assert n==target
                depths.append(n)
        counts[dim]=count
    record("DEPOLARIZING_SPECTRA",status="COMPUTATION_PASS",counts=counts,total=budget.used["spectra"],fixed_spectra=fixed,max_depth=max(depths),grid_denominator=16,contraction=[str(q) for q in qs])
with tracer.span("noncommuting_qubit_states"):
    checked=0;fixed=0;max_depth=0
    for a,b,c in product(range(-8,9),repeat=3):
        guard()
        ss=a*a+b*b+c*c
        if ss>64: continue
        if ss==0:fixed+=1;continue
        for q in qs:
            budget.consume("bloch");checked+=1
            # PSD via exact determinant of (I+r dot Pauli)/2.
            v=tuple(F(x,8) for x in (a,b,c));n=0
            while True:
                budget.consume("inverse_steps")
                prev=tuple(x/q for x in v)
                determinant=(1-sum(x*x for x in prev))/4
                if determinant<0:break
                v=prev;n+=1
                assert n<256
            # Independent squared eigenvalue threshold q^(2n)>=|r|^2.
            rhs=F(ss,64);m=0
            while q**(2*(m+1))>=rhs:m+=1
            assert n==m
            max_depth=max(max_depth,n)
    record("QUBIT_BLOCH",status="COMPUTATION_PASS",cases=checked,fixed_points=fixed,max_depth=max_depth,grid_denominator=8)
with tracer.span("finite_function_core"):
    vertices=0
    for n in range(1,6):
        for f in product(range(n),repeat=n):
            guard();budget.consume("maps")
            image=set(range(n));images=[image]
            for _ in range(n): image={f[x] for x in image};images.append(image)
            core=images[-1]
            assert {f[x] for x in core}==core
            for x in range(n):
                vertices+=1;y=f[x];cycle=False
                for _ in range(n):
                    if y==x:cycle=True;break
                    y=f[y]
                assert cycle==(x in core)
                if not cycle:
                    depth=max(k for k,s in enumerate(images) if x in s)
                    assert depth<n and x not in images[depth+1]
    record("FINITE_FUNCTION_CORE",status="COMPUTATION_PASS",maps=budget.used["maps"],vertices=vertices,max_states=5)
with tracer.span("time_dependent_counterexample"):
    bias=F(1,4);p=F(1)
    for k in range(1,257):
        guard();budget.consume("varying")
        q=(1+F(1,2**k))/(1+F(1,2**(k-1)))
        assert 0<q<1
        past=bias/q
        assert 0<bias<past<F(1,2) and q*past==bias
        bias=past;p*=q
        assert p==(1+F(1,2**k))/2 and p*past==F(1,4)
    record("NONUNIFORM_MIXING_COUNTEREXAMPLE",status="COMPUTATION_PASS",steps=budget.used["varying"],analytic_product_limit="1/2",present_bias="1/4",past_bias_limit="1/2")
f=(2,2,3,3);assert f[0]==f[1]==2 and f[2]==3 and f[3]==3
assert not any(x in (0,1) for x in f)
record("NONINJECTIVE_MULTIPLE_ROOTS",status="COMPUTATION_PASS",map=f,roots=[0,1],target=2)
record("EXECUTION",python=platform.python_version(),budget=budget.used,source_hash=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
receipt.result="CONDITIONAL_ANALYTIC_BRIDGE_AND_BOUNDED_EXACT_CHECKS"
receipt.boundary="New Lean formalization NOT_RUN. No physical derivation of universal mixing law, no global origin, no independent review. Classifier receives supplied claim metadata."
receipt.write(out/"receipt.json")
print("REPOSITORY_WRITES := 0")
print("UNIVERSAL_ZERO_DAY := OPEN")
```

Replay source SHA-256: 1bbac16f23fc1e13288249affc045e5753dc19e1b07bdb382bb9297b0942e438
