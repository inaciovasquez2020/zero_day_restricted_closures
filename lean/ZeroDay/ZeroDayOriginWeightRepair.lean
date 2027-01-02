import ZeroDayAtomicWeights

namespace ZeroDayOriginWeightRepair

noncomputable def originWeight : ENNReal :=
  ENNReal.ofReal (1 / 2 : ℝ)

theorem origin_weight_half :
    originWeight = (1 / 2 : ENNReal) := by
  unfold originWeight
  rw [ENNReal.ofReal_div_of_pos (by norm_num)]
  norm_num

end ZeroDayOriginWeightRepair

#print axioms ZeroDayOriginWeightRepair.origin_weight_half
