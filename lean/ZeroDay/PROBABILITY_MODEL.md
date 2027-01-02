# Explicit Zero Day causal-origin probability model

## Verified scope

- 89 integrated theorems.
- One auxiliary conversion theorem.
- Ten Lean source modules.
- Exact audit of all 90 declarations.
- Original 23-theorem regression verifier retained.

## Main results

The construction establishes bounded-past and finite-record
origin criteria, structural counterexamples, sequential
origin characterizations, and an explicit countably additive
probability measure on Option Nat.

The constructed measure has total mass one.

The probability of a unique causal origin is exactly one half
within this particular model.

Load-bearing declarations:

- ZeroDayProbabilityMeasure.model_is_probability
- ZeroDayProbabilityMeasure.exact_origin_probability
- ZeroDayProbabilityMeasure.exact_unique_origin_probability

## Dependency identity

Lean: leanprover/lean4:v4.29.0

Mathlib:
69cbc416b3f58ba11e331db067644d0508e78341

Permitted axioms:

- propext
- Classical.choice
- Quot.sound

## Limitations

The probability distribution is explicitly selected as part
of the mathematical model. It is not derived from empirical
physical laws.

The model does not establish that the physical universe has
a unique beginning or that its probability is one half.

Universal Zero Day remains OPEN.

Finite-prefix measure identities and general stochastic
extensions remain separate research obligations.

Independent novelty assessment remains pending.

## Verification

Run verification/verify_zero_day_probability.py with
Python 3 and a LEAN_PATH containing the compiled pinned
Mathlib environment and its dependencies.

The dedicated GitHub workflow provisions the pinned
dependency and runs the complete verifier.

The original dependency-free verifier remains unchanged.
