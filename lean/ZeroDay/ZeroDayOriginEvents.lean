import ZeroDayCausalOrigin
import ZeroDayQuadraticLimit

namespace ZeroDayOriginEvents

open ZeroDayBoundedPast
open ZeroDayCausalOrigin

def GoodPrefix
    (r : Nat → Nat → Prop)
    (N : Nat) : Prop :=
  ∀ n : Nat, 0 < n → n ≤ N →
    ∃ m, r m n

theorem prefix_zero
    (r : Nat → Nat → Prop) :
    GoodPrefix r 0 := by
  intro n hn hN
  omega

theorem prefix_antitone
    (r : Nat → Nat → Prop)
    (M N : Nat)
    (hMN : M ≤ N)
    (h : GoodPrefix r N) :
    GoodPrefix r M := by
  intro n hn hm
  exact h n hn (Nat.le_trans hm hMN)

theorem prefix_successor_iff
    (r : Nat → Nat → Prop)
    (N : Nat) :
    GoodPrefix r (N + 1) ↔
      GoodPrefix r N ∧
      (∃ m, r m (N + 1)) := by
  constructor
  · intro h
    constructor
    · exact prefix_antitone r N (N + 1)
        (by omega) h
    · exact h (N + 1) (by omega) (by omega)
  · intro h n hn hN
    by_cases he : n = N + 1
    · subst n
      exact h.2
    · exact h.1 n hn (by omega)

theorem all_prefixes_iff
    (r : Nat → Nat → Prop) :
    (∀ N, GoodPrefix r N) ↔
      (∀ n : Nat, 0 < n → ∃ m, r m n) := by
  constructor
  · intro h n hn
    exact h n n hn (Nat.le_refl n)
  · intro h N n hn _
    exact h n hn

theorem all_prefixes_iff_first
    (r : Nat → Nat → Prop)
    (hbirth : ∀ a b, r a b → a < b)
    (htrans : ∀ a b c,
      r a b → r b c → r a c) :
    (∀ N, GoodPrefix r N) ↔
      FirstState r 0 := by
  exact (all_prefixes_iff r).trans
    (sequential_growth_origin_iff
      r hbirth htrans).symm

theorem first_state_zero
    (r : Nat → Nat → Prop)
    (hbirth : ∀ a b, r a b → a < b)
    (z : Nat)
    (hz : FirstState r z) :
    z = 0 := by
  cases hz 0 with
  | inl he => exact he
  | inr hr =>
    have hh := hbirth z 0 hr
    omega

theorem all_prefixes_iff_unique_origin
    (r : Nat → Nat → Prop)
    (hbirth : ∀ a b, r a b → a < b)
    (htrans : ∀ a b c,
      r a b → r b c → r a c) :
    (∀ N, GoodPrefix r N) ↔
      (∃ z, FirstState r z ∧
        ∀ w, FirstState r w → w = z) := by
  constructor
  · intro h
    refine ⟨0, ?_, ?_⟩
    · exact
        (all_prefixes_iff_first
          r hbirth htrans).mp h
    · intro w hw
      exact first_state_zero r hbirth w hw
  · intro h
    obtain ⟨z, hz, _⟩ := h
    have he := first_state_zero r hbirth z hz
    subst z
    exact
      (all_prefixes_iff_first
        r hbirth htrans).mpr hz

theorem empty_birth_excludes_prefix
    (r : Nat → Nat → Prop)
    (n N : Nat)
    (hn : 0 < n)
    (hN : n ≤ N)
    (hempty : ∀ m, ¬ r m n) :
    ¬ GoodPrefix r N := by
  intro h
  obtain ⟨m, hm⟩ := h n hn hN
  exact hempty m hm

theorem natural_prefix_nonvacuous
    (N : Nat) :
    GoodPrefix (fun a b : Nat => a < b) N := by
  intro n hn _
  exact ⟨0, hn⟩

theorem empty_relation_prefix_failure :
    ¬ GoodPrefix (fun _ _ : Nat => False) 1 := by
  intro h
  obtain ⟨m, hm⟩ := h 1 (by omega) (by omega)
  exact hm

end ZeroDayOriginEvents

#print axioms ZeroDayOriginEvents.prefix_zero
#print axioms ZeroDayOriginEvents.prefix_antitone
#print axioms ZeroDayOriginEvents.prefix_successor_iff
#print axioms ZeroDayOriginEvents.all_prefixes_iff
#print axioms ZeroDayOriginEvents.all_prefixes_iff_first
#print axioms ZeroDayOriginEvents.first_state_zero
#print axioms ZeroDayOriginEvents.all_prefixes_iff_unique_origin
#print axioms ZeroDayOriginEvents.empty_birth_excludes_prefix
#print axioms ZeroDayOriginEvents.natural_prefix_nonvacuous
#print axioms ZeroDayOriginEvents.empty_relation_prefix_failure
