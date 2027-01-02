import Mathlib
import ZeroDayMeasureBridge

open Filter Finset
open scoped Topology BigOperators

namespace ZeroDayAtomicWeights

noncomputable def failureWeight (n : Nat) : ℝ :=
  1 / (2 * ((n : ℝ) + 1) * ((n : ℝ) + 2))

theorem failure_weight_nonnegative
    (n : Nat) :
    0 ≤ failureWeight n := by
  unfold failureWeight
  positivity

theorem failure_weight_positive
    (n : Nat) :
    0 < failureWeight n := by
  unfold failureWeight
  positivity

theorem failure_weight_telescopes
    (n : Nat) :
    failureWeight n =
      1 / (2 * ((n : ℝ) + 1)) -
      1 / (2 * ((n : ℝ) + 2)) := by
  unfold failureWeight
  have h1 : (n : ℝ) + 1 ≠ 0 := by positivity
  have h2 : (n : ℝ) + 2 ≠ 0 := by positivity
  field_simp
  <;> ring

theorem finite_failure_mass
    (n : Nat) :
    (∑ k ∈ Finset.range n, failureWeight k) =
      1 / 2 - 1 / (2 * ((n : ℝ) + 1)) := by
  induction n with
  | zero =>
    norm_num
  | succ n ih =>
    rw [Finset.sum_range_succ, ih,
      failure_weight_telescopes]
    push_cast
    ring

theorem shifted_denominator_diverges :
    Tendsto
      (fun n : Nat => 2 * ((n : ℝ) + 1))
      atTop atTop := by
  apply tendsto_atTop.2
  intro b
  obtain ⟨N, hN⟩ := exists_nat_ge b
  filter_upwards [eventually_ge_atTop N] with n hn
  have hc : (N : ℝ) ≤ (n : ℝ) := by
    exact_mod_cast hn
  have hp : 0 ≤ (n : ℝ) := by positivity
  linarith

theorem reciprocal_tail_vanishes :
    Tendsto
      (fun n : Nat => 1 / (2 * ((n : ℝ) + 1)))
      atTop (𝓝 0) := by
  simpa only [one_div, Function.comp_def] using
    (tendsto_inv_atTop_zero :
      Tendsto (fun x : ℝ => x⁻¹)
        atTop (𝓝 0)).comp
          shifted_denominator_diverges

theorem failure_mass_hasSum :
    HasSum failureWeight (1 / 2 : ℝ) := by
  apply (hasSum_iff_tendsto_nat_of_nonneg
    failure_weight_nonnegative (1 / 2)).2
  have h :
      Tendsto
        (fun n : Nat =>
          (1 / 2 : ℝ) -
            1 / (2 * ((n : ℝ) + 1)))
        atTop (𝓝 (1 / 2 : ℝ)) := by
    simpa only [sub_zero] using
      (tendsto_const_nhds :
        Tendsto (fun _ : Nat => (1 / 2 : ℝ))
          atTop (𝓝 (1 / 2 : ℝ))).sub
            reciprocal_tail_vanishes
  simpa only [finite_failure_mass] using h

theorem failure_mass_summable :
    Summable failureWeight :=
  failure_mass_hasSum.summable

theorem failure_mass_tsum :
    (∑' n : Nat, failureWeight n) =
      (1 / 2 : ℝ) :=
  failure_mass_hasSum.tsum_eq

noncomputable def atomicFailureWeight (n : Nat) : ENNReal :=
  ENNReal.ofReal (failureWeight n)

theorem atomic_failure_mass_tsum :
    (∑' n : Nat, atomicFailureWeight n) =
      ENNReal.ofReal (1 / 2 : ℝ) := by
  unfold atomicFailureWeight
  rw [← ENNReal.ofReal_tsum_of_nonneg
    failure_weight_nonnegative failure_mass_summable]
  rw [failure_mass_tsum]

theorem atomic_total_mass :
    ENNReal.ofReal (1 / 2 : ℝ) +
      (∑' n : Nat, atomicFailureWeight n) = 1 := by
  rw [atomic_failure_mass_tsum]
  rw [← ENNReal.ofReal_add (by norm_num) (by norm_num)]
  norm_num

end ZeroDayAtomicWeights

#print axioms ZeroDayAtomicWeights.failure_weight_nonnegative
#print axioms ZeroDayAtomicWeights.failure_weight_positive
#print axioms ZeroDayAtomicWeights.failure_weight_telescopes
#print axioms ZeroDayAtomicWeights.finite_failure_mass
#print axioms ZeroDayAtomicWeights.shifted_denominator_diverges
#print axioms ZeroDayAtomicWeights.reciprocal_tail_vanishes
#print axioms ZeroDayAtomicWeights.failure_mass_hasSum
#print axioms ZeroDayAtomicWeights.failure_mass_summable
#print axioms ZeroDayAtomicWeights.failure_mass_tsum
#print axioms ZeroDayAtomicWeights.atomic_failure_mass_tsum
#print axioms ZeroDayAtomicWeights.atomic_total_mass
