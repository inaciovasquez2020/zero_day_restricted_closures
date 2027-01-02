import ZeroDayCausalOrigin

namespace ZeroDayQuadraticLimit

open ZeroDayCausalOrigin

def num (n : Nat) : Nat := n + 2

def den (n : Nat) : Nat := 2 * (n + 1)

theorem denominator_positive (n : Nat) :
    0 < den n := by
  unfold den
  omega

theorem exact_product_ratio (n : Nat) :
    den n * quadraticNumerator n =
      num n * quadraticDenominator n := by
  exact quadratic_product_identity n

theorem exact_error_identity (n : Nat) :
    2 * num n = den n + 2 := by
  unfold num den
  omega

theorem strictly_above_half (n : Nat) :
    den n < 2 * num n := by
  unfold num den
  omega

theorem strictly_below_one (n : Nat)
    (hn : 0 < n) :
    num n < den n := by
  unfold num den
  omega

theorem reciprocal_convergence_certificate
    (k : Nat) (hk : 0 < k) :
    ∃ N : Nat, ∀ n : Nat, N ≤ n →
      den n < 2 * num n ∧
      k * (2 * num n - den n) <
        2 * den n := by
  refine ⟨k, ?_⟩
  intro n hn
  constructor
  · exact strictly_above_half n
  · have he : 2 * num n - den n = 2 := by
      unfold num den
      omega
    rw [he]
    unfold den
    omega

end ZeroDayQuadraticLimit

#print axioms ZeroDayQuadraticLimit.denominator_positive
#print axioms ZeroDayQuadraticLimit.exact_product_ratio
#print axioms ZeroDayQuadraticLimit.exact_error_identity
#print axioms ZeroDayQuadraticLimit.strictly_above_half
#print axioms ZeroDayQuadraticLimit.strictly_below_one
#print axioms ZeroDayQuadraticLimit.reciprocal_convergence_certificate
