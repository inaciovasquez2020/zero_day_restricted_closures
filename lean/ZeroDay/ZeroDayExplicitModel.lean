import ZeroDayOriginEvents

namespace ZeroDayExplicitModel

open ZeroDayBoundedPast
open ZeroDayCausalOrigin
open ZeroDayOriginEvents

-- none: no empty post-initial birth.
-- some k: the first empty birth is k + 1.

def history (t : Option Nat)
    (a b : Nat) : Prop :=
  a = 0 ∧ 0 < b ∧
    t ≠ some (b - 1)

theorem history_birth_order
    (t : Option Nat) :
    ∀ a b, history t a b → a < b := by
  intro a b h
  obtain ⟨ha, hb, _⟩ := h
  omega

theorem history_transitive
    (t : Option Nat) :
    ∀ a b c,
      history t a b →
      history t b c →
      history t a c := by
  intro a b c hab hbc
  obtain ⟨_, hb, _⟩ := hab
  obtain ⟨he, _, _⟩ := hbc
  omega

theorem no_failure_prefix
    (N : Nat) :
    GoodPrefix (history none) N := by
  intro n hn _
  exact ⟨0, rfl, hn, by simp⟩

theorem designated_empty_birth
    (k : Nat) :
    ∀ m, ¬ history (some k) m (k + 1) := by
  intro m h
  have he : k + 1 - 1 = k := by omega
  exact h.2.2 (by rw [he])

theorem failure_prefix_iff
    (k N : Nat) :
    GoodPrefix (history (some k)) N ↔
      N ≤ k := by
  constructor
  · intro h
    by_cases he : N ≤ k
    · exact he
    · have hk : k + 1 ≤ N := by omega
      obtain ⟨m, hm⟩ :=
        h (k + 1) (by omega) hk
      exact False.elim
        (designated_empty_birth k m hm)
  · intro h n hn hN
    refine ⟨0, rfl, hn, ?_⟩
    intro he
    have hh : k = n - 1 :=
      Option.some.inj he
    omega

theorem explicit_origin_iff
    (t : Option Nat) :
    (∃ z, FirstState (history t) z) ↔
      t = none := by
  cases t with
  | none =>
    constructor
    · intro _
      rfl
    · intro _
      refine ⟨0, ?_⟩
      intro n
      by_cases hn : n = 0
      · exact Or.inl hn.symm
      · exact Or.inr
          ⟨rfl, by omega, by simp⟩
  | some k =>
    constructor
    · intro h
      exact False.elim
        (sequential_growth_empty_birth_no_origin
          (history (some k))
          (history_birth_order (some k))
          (k + 1)
          (by omega)
          (designated_empty_birth k)
          h)
    · intro h
      cases h

def massNum (n : Nat) : Nat := n

def massDen (n : Nat) : Nat :=
  2 * (n + 1)

theorem mass_den_positive (n : Nat) :
    0 < massDen n := by
  unfold massDen
  omega

theorem mass_survival_normalization
    (n : Nat) :
    massNum n +
      ZeroDayQuadraticLimit.num n =
      massDen n := by
  unfold massNum massDen
    ZeroDayQuadraticLimit.num
  omega

-- Denominator-cleared identity:
-- n/[2(n+1)] + 1/[2(n+1)(n+2)]
-- = (n+1)/[2(n+2)].

theorem mass_increment_identity
    (n : Nat) :
    n * (n + 2) + 1 =
      (n + 1) * (n + 1) := by
  simp only [Nat.mul_add, Nat.add_mul,
    Nat.mul_one, Nat.one_mul]
  omega

theorem mass_below_half (n : Nat) :
    2 * massNum n < massDen n := by
  unfold massNum massDen
  omega

theorem mass_half_error (n : Nat) :
    massDen n = 2 * massNum n + 2 := by
  unfold massNum massDen
  omega

theorem mass_convergence_certificate
    (k : Nat) :
    ∃ N : Nat, ∀ n : Nat, N ≤ n →
      2 * massNum n < massDen n ∧
      k * (massDen n - 2 * massNum n) <
        2 * massDen n := by
  refine ⟨k, ?_⟩
  intro n hn
  constructor
  · exact mass_below_half n
  · have he :
        massDen n - 2 * massNum n = 2 := by
      unfold massDen massNum
      omega
    rw [he]
    unfold massDen
    omega

end ZeroDayExplicitModel

#print axioms ZeroDayExplicitModel.history_birth_order
#print axioms ZeroDayExplicitModel.history_transitive
#print axioms ZeroDayExplicitModel.no_failure_prefix
#print axioms ZeroDayExplicitModel.designated_empty_birth
#print axioms ZeroDayExplicitModel.failure_prefix_iff
#print axioms ZeroDayExplicitModel.explicit_origin_iff
#print axioms ZeroDayExplicitModel.mass_den_positive
#print axioms ZeroDayExplicitModel.mass_survival_normalization
#print axioms ZeroDayExplicitModel.mass_increment_identity
#print axioms ZeroDayExplicitModel.mass_below_half
#print axioms ZeroDayExplicitModel.mass_half_error
#print axioms ZeroDayExplicitModel.mass_convergence_certificate
