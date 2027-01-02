# ZD-PHYSICAL-01 — Physical origin bridge: adversarial audit

## Provenance
- Zero Day production revision: 118c745f1728974c62738499080900c2ee2a363d.
- Research Agent Toolkit revision: e4d64588e6ddda6b5e0f4673f94d38b04662fc90.
- Read-only source audit: Git blob identities recomputed for 17 retrieved files.
- Toolkit modules executed: engine, gates, budgets, trace, receipts, index, URF-AI classifier.
- Execution: isolated Python environment; not a fresh authoritative Mac or Lean build.
- No repository writes, no external publication, no paid model calls.
- New arguments below are analytical proofs; independent scholarly review and new Lean verification NOT_RUN.

## Obstruction A: continuum subdivision
Let p precede q along a future-directed timelike curve. For every positive integer n, subdivide the parameter interval into n equal parts, giving a strict chronological chain of length n ending at q. ZeroDayBoundedPast.BoundedPast fails at q. This is independent of the elapsed proper time. In particular, finite physical age cannot itself establish the bounded-past premise with r equal to the unrestricted chronological relation.

## Obstruction B: finite-horizon, locally finite, common-past countermodel
Work in a fixed positive-cosmological-constant de Sitter static patch, in units c=1, with radius L>0:

    ds^2 = -(1-r^2/L^2)dt^2 + (1-r^2/L^2)^(-1)dr^2 + r^2 dOmega_2^2,
    t in R, 0 <= r < L.

The static central worldline has proper time t extending to both infinities; the cosmological horizon has finite area 4*pi*L^2 and semiclassical entropy A/(4 G hbar) in units k_B=1. This is NOT an assertion of a finite-dimensional global Hilbert space.

Sprinkle events with a homogeneous Poisson point process of intensity rho>0 relative to Lorentzian four-volume. For k=1,2,... use slabs

    W_k = { -4kL < t < -4kL + L, 0 <= r < L/2 }.

The determinant gives dV = r^2 sin(theta) dt dr dtheta dphi. Hence V(W_k)=pi*L^4/6. Slab occupancies are independent Bernoulli variables with success probability p=1-exp(-rho*pi*L^4/6)>0. The probability of no occupied slabs among N independent trials is (1-p)^N, tending to zero. Applying this to every tail proves almost surely infinitely many occupied slabs.

For r <= L/2, coordinate light travel to the center is bounded above by (L/2)/(3/4)=2L/3; using the center, the two-leg light travel time between core points is <=4L/3. Distinct successive slabs have gap at least 3L, so every point in an earlier selected slab chronologically precedes every point in a later selected slab. Arbitrary sampled points with r<L have finite optical travel time to/from the center, and the slabs extend without bound toward t=-infinity. Thus almost surely every sampled point has arbitrarily long past chains, every pair of sampled points has a sampled common predecessor, and no sampled first or minimal event exists.

Local finiteness: any causal interval between two fixed finite-time endpoints lies in their finite coordinate-time range. The entire patch has four-volume per unit t equal to 4*pi*L^3/3. Every finite time-window of the patch therefore contains finitely many sprinkled events a.s.; applying this to the countable integer time-window cover guarantees local finiteness for all sampled pairs.

Conclusion: a locally finite Poisson causal-set model on a stationary patch with finite horizon entropy and common past need not have bounded past. The countermodel is kinematical, not a derivation of a full quantum-gravity dynamical model; no inference about the actual universe is made. It refutes the attempted implication from these listed properties alone, not the verified Zero Day theorem. It does not assume or establish finite permanent record growth.

## Obstruction C: local observation does not determine a global boundary
Compare flat vacuum spacetimes R x T^3 and (0,infinity) x T^3 with the same product metric. Any observation with endpoints at positive time has exactly the same chronological diamond in both, because causal curves have monotonic coordinate time. The former admits complete timelike curves, the latter has a restricted, extendible past boundary. This is an observational indistinguishability example, not two distinct maximal vacuum solutions or proof of an actual beginning. The computed finite comparison used a 1+1 dimensional circle-grid analogue only.

## Refined sufficient bridge (analytic, conditional)
If an independently defined physically resolved event relation r admits a nonnegative real budget B and a positive uniform increment epsilon such that B(y)>=B(x)+epsilon on every r-edge, then every n-edge chain ending at y has n*epsilon<=B(y) by telescoping. It satisfies the existing pointwise bounded-past definition, with bound floor(B(y)/epsilon), provided B(y) is finite. Unlike a single global finite capacity, this permits unbounded growth into the future. Common past and nonemptiness remain necessary for the specific unique-origin theorem. 
The open task is deriving this strict positive increment (or a different independently justified past-depth bound) and a physically valid event relation. Stationary systems, reversible dynamics, and finite area alone do not supply it. An observationally and dynamically justified restriction excluding stationary recurrent histories is required. A finite entropy bound does not itself imply permanent record growth, a uniform increment, a minimum event spacing, or an origin.

## Source references
- Repository: https://github.com/inaciovasquez2020/zero_day_restricted_closures/tree/118c745f1728974c62738499080900c2ee2a363d
- Toolkit: https://github.com/inaciovasquez2020/chronos-urf-rr/tree/e4d64588e6ddda6b5e0f4673f94d38b04662fc90/tools/research-agent-toolkit
- Surya, The causal set approach to quantum gravity: https://arxiv.org/abs/1903.11544
- Gibbons and Hawking, Cosmological event horizons, thermodynamics, and particle creation: https://doi.org/10.1103/PhysRevD.15.2738
- Chandrasekaran, Longo, Penington, Witten, An Algebra of Observables for de Sitter Space: https://arxiv.org/abs/2206.10780
- Borde, Guth, Vilenkin, Inflationary spacetimes are not past-complete: https://arxiv.org/abs/gr-qc/0110012
- Quantum recurrence: https://doi.org/10.1103/PhysRev.107.337

## Execution boundary
Tests were bounded and used exact rational arithmetic or finite combinatorial enumeration. The toolkit classifier consumed supplied claim metadata and was not an independent theorem checker. No authenticated proof object was supplied for the new claims. The final receipt is reproduced below. New Lean verification, real cosmological applicability, originality and independent review remain NOT_RUN/OPEN.

## Raw toolkit session receipt

```json
{
  "boundary": "No universal physical origin conclusion; Lean verification of new obstruction not run; no independent review.",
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
  "objective": "Audit physical realization of bounded causal history",
  "result": "ANALYTIC_OBSTRUCTION_AND_BOUNDED_TESTS",
  "session_id": "ZD-PHYSICAL-01",
  "verifications": [
    {
      "claim_id": "universal-from-local-finiteness",
      "classification": "OVERCLAIMED_LEDGER",
      "name": "URF_AI_CLASSIFICATION",
      "reason": "claimed scope exceeds formal scope"
    },
    {
      "claim_id": "universal-origin",
      "classification": "INCOMPLETE_LEDGER",
      "name": "URF_AI_CLASSIFICATION",
      "reason": "MissingProofObject"
    },
    {
      "claim_id": "new-continuum-obstruction",
      "classification": "INCOMPLETE_LEDGER",
      "name": "URF_AI_CLASSIFICATION",
      "reason": "MissingProofObject"
    },
    {
      "chains": 256,
      "edges": 32896,
      "max_chain_length": 256,
      "name": "RATIONAL_SUBDIVISION",
      "status": "COMPUTATION_PASS"
    },
    {
      "max_states": 8,
      "name": "REVERSIBLE_FINITE_STATE",
      "permutations": 46233,
      "status": "COMPUTATION_PASS"
    },
    {
      "dimensions": "1+1 grid analogue",
      "name": "CAUSAL_WINDOW_GRID",
      "observation_points": 64,
      "ordered_pairs": 4096,
      "status": "COMPUTATION_PASS"
    },
    {
      "inter_slab_gap_L": 3,
      "name": "STATIC_DE_SITTER_TUBE",
      "radial_cases": 1025,
      "slab_pairs": 2016,
      "status": "COMPUTATION_PASS",
      "two_leg_light_time_bound_L": "4/3",
      "volume_coefficient_pi_L4": "1/6"
    }
  ]
}
```

Raw receipt SHA-256: 3d75083ee5c2a2944b32103c53661496da7b7c35f2e9c1cc506617d12d6c7de4
