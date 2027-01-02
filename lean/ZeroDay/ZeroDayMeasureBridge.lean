import Mathlib
import ZeroDayExplicitModel

open MeasureTheory
open ZeroDayBoundedPast
open ZeroDayExplicitModel

namespace ZeroDayMeasureBridge

local instance : MeasurableSpace (Option Nat) := ⊤

def originEvent : Set (Option Nat) :=
  {t | ∃ z, FirstState (history t) z}

theorem origin_event_singleton :
    originEvent = {none} := by
  ext t
  change (∃ z, FirstState (history t) z) ↔ t = none
  exact explicit_origin_iff t

theorem origin_event_measurable :
    MeasurableSet originEvent := by
  trivial

theorem origin_measure_reduction
    (μ : Measure (Option Nat)) :
    μ originEvent = μ {none} := by
  rw [origin_event_singleton]

theorem origin_probability_half
    (μ : Measure (Option Nat))
    (h : μ {none} = (1 / 2 : ENNReal)) :
    μ originEvent = (1 / 2 : ENNReal) := by
  rw [origin_measure_reduction, h]

end ZeroDayMeasureBridge

#print axioms ZeroDayMeasureBridge.origin_event_singleton
#print axioms ZeroDayMeasureBridge.origin_event_measurable
#print axioms ZeroDayMeasureBridge.origin_measure_reduction
#print axioms ZeroDayMeasureBridge.origin_probability_half
