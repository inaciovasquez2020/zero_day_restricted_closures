import ZeroDayAtomicWeights
import ZeroDayMeasureBridge
import ZeroDayOriginWeightRepair

open MeasureTheory
open ZeroDayAtomicWeights
open ZeroDayMeasureBridge
open ZeroDayBoundedPast
open ZeroDayExplicitModel

namespace ZeroDayProbabilityMeasure

local instance : MeasurableSpace (Option Nat) := ⊤

local instance : MeasurableSingletonClass (Option Nat) :=
  ⟨fun _ => by trivial⟩

noncomputable def originWeight : ENNReal :=
  ENNReal.ofReal (1 / 2 : ℝ)

noncomputable def failureMeasure (n : Nat) :
    Measure (Option Nat) :=
  atomicFailureWeight n • Measure.dirac (some n)

noncomputable def allFailures :
    Measure (Option Nat) :=
  Measure.sum failureMeasure

noncomputable def modelMeasure :
    Measure (Option Nat) :=
  originWeight • Measure.dirac none + allFailures

theorem origin_weight_half :
    originWeight = (1 / 2 : ENNReal) := by
  exact ZeroDayOriginWeightRepair.origin_weight_half

theorem failure_measure_univ (n : Nat) :
    failureMeasure n Set.univ =
      atomicFailureWeight n := by
  unfold failureMeasure
  rw [Measure.smul_apply, Measure.dirac_apply]
  simp

theorem failure_measure_origin_zero (n : Nat) :
    failureMeasure n {none} = 0 := by
  unfold failureMeasure
  rw [Measure.smul_apply, Measure.dirac_apply]
  simp [Set.indicator]

theorem all_failures_univ :
    allFailures Set.univ = originWeight := by
  unfold allFailures
  rw [Measure.sum_apply failureMeasure MeasurableSet.univ]
  simp only [failure_measure_univ]
  exact atomic_failure_mass_tsum

theorem all_failures_origin_zero :
    allFailures {none} = 0 := by
  unfold allFailures
  have hs : MeasurableSet ({none} : Set (Option Nat)) :=
    by trivial
  rw [Measure.sum_apply failureMeasure hs]
  simp only [failure_measure_origin_zero, tsum_zero]

theorem model_measure_univ :
    modelMeasure Set.univ = 1 := by
  unfold modelMeasure
  rw [Measure.add_apply]
  rw [Measure.smul_apply, Measure.dirac_apply]
  simp only [Set.indicator_univ, Pi.one_apply,
    smul_eq_mul, mul_one]
  rw [all_failures_univ]
  unfold originWeight
  rw [← ENNReal.ofReal_add (by norm_num) (by norm_num)]
  norm_num

theorem model_measure_origin_singleton :
    modelMeasure {none} = (1 / 2 : ENNReal) := by
  unfold modelMeasure
  have hs : MeasurableSet ({none} : Set (Option Nat)) :=
    by trivial
  rw [Measure.add_apply]
  rw [Measure.smul_apply, Measure.dirac_apply]
  rw [all_failures_origin_zero]
  simp [Set.indicator, origin_weight_half]

theorem model_is_probability :
    IsProbabilityMeasure modelMeasure :=
  ⟨model_measure_univ⟩

theorem exact_origin_probability :
    modelMeasure originEvent = (1 / 2 : ENNReal) := by
  rw [origin_event_singleton]
  exact model_measure_origin_singleton

theorem exact_unique_origin_probability :
    modelMeasure
      {t : Option Nat |
        ∃ z, FirstState (history t) z ∧
          ∀ w, FirstState (history t) w → w = z} =
      (1 / 2 : ENNReal) := by
  have he :
      {t : Option Nat |
        ∃ z, FirstState (history t) z ∧
          ∀ w, FirstState (history t) w → w = z} =
        originEvent := by
    ext t
    change
      (∃ z, FirstState (history t) z ∧
        ∀ w, FirstState (history t) w → w = z) ↔
      (∃ z, FirstState (history t) z)
    constructor
    · rintro ⟨z, hz, _⟩
      exact ⟨z, hz⟩
    · rintro ⟨z, hz⟩
      refine ⟨z, hz, ?_⟩
      intro w hw
      have h1 :=
        ZeroDayOriginEvents.first_state_zero
          (history t) (history_birth_order t) z hz
      have h2 :=
        ZeroDayOriginEvents.first_state_zero
          (history t) (history_birth_order t) w hw
      exact h2.trans h1.symm
  rw [he]
  exact exact_origin_probability

end ZeroDayProbabilityMeasure

#print axioms ZeroDayProbabilityMeasure.origin_weight_half
#print axioms ZeroDayProbabilityMeasure.failure_measure_univ
#print axioms ZeroDayProbabilityMeasure.failure_measure_origin_zero
#print axioms ZeroDayProbabilityMeasure.all_failures_univ
#print axioms ZeroDayProbabilityMeasure.all_failures_origin_zero
#print axioms ZeroDayProbabilityMeasure.model_measure_univ
#print axioms ZeroDayProbabilityMeasure.model_measure_origin_singleton
#print axioms ZeroDayProbabilityMeasure.model_is_probability
#print axioms ZeroDayProbabilityMeasure.exact_origin_probability
#print axioms ZeroDayProbabilityMeasure.exact_unique_origin_probability
