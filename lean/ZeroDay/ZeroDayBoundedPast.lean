import Std
import Std.Tactic

universe u

namespace ZeroDayBoundedPast

def PastChain {α : Type u}
    (r : α → α → Prop) :
    Nat → α → Prop
  | 0, _ => True
  | Nat.succ n, x =>
      ∃ y, r y x ∧ PastChain r n y

def BoundedPast {α : Type u}
    (r : α → α → Prop) : Prop :=
  ∀ x, ∃ b : Nat,
    ∀ n, PastChain r n x → n ≤ b

def FirstState {α : Type u}
    (r : α → α → Prop)
    (z : α) : Prop :=
  ∀ x, z = x ∨ r z x

def CommonPast {α : Type u}
    (r : α → α → Prop) : Prop :=
  ∀ a b, ∃ c,
    (c = a ∨ r c a) ∧
    (c = b ∨ r c b)

theorem chain_length_le_rank
    {α : Type u}
    (r : α → α → Prop)
    (rank : α → Nat)
    (hs : ∀ a b,
      r a b → rank a < rank b) :
    ∀ n x,
      PastChain r n x → n ≤ rank x := by
  intro n
  induction n with
  | zero =>
      intro x h
      omega
  | succ n ih =>
      intro x h
      change
        ∃ y, r y x ∧ PastChain r n y at h
      obtain ⟨y, hy, hc⟩ := h
      have h1 := ih y hc
      have h2 := hs y x hy
      omega

theorem bounded_has_max
    (p : Nat → Prop)
    (h0 : p 0) :
    ∀ b : Nat,
      (∀ n, p n → n ≤ b) →
      ∃ m, p m ∧
        (∀ n, p n → n ≤ m) := by
  classical
  intro b
  induction b with
  | zero =>
      intro hb
      exact ⟨0, h0, hb⟩
  | succ b ih =>
      intro hb
      by_cases hm : p (b + 1)
      · exact ⟨b + 1, hm, hb⟩
      · apply ih
        intro n hn
        have hle := hb n hn
        by_cases he : n = b + 1
        · exact False.elim (hm (he ▸ hn))
        · omega

theorem rank_iff_bounded_past
    {α : Type u}
    (r : α → α → Prop) :
    (∃ rank : α → Nat,
      ∀ a b, r a b → rank a < rank b) ↔
    BoundedPast r := by
  constructor
  · intro h
    obtain ⟨rank, hs⟩ := h
    intro x
    exact ⟨rank x,
      fun n hn =>
        chain_length_le_rank r rank hs n x hn⟩
  · intro h
    classical
    have hm : ∀ x : α,
        ∃ m : Nat,
          PastChain r m x ∧
          (∀ n, PastChain r n x → n ≤ m) := by
      intro x
      obtain ⟨b, hb⟩ := h x
      exact bounded_has_max
        (fun n => PastChain r n x)
        True.intro b hb
    let rank : α → Nat :=
      fun x => Classical.choose (hm x)
    refine ⟨rank, ?_⟩
    intro a b hab
    have ha : PastChain r (rank a) a :=
      (Classical.choose_spec (hm a)).1
    have hstep :
        PastChain r (rank a + 1) b :=
      ⟨a, hab, ha⟩
    have hb : rank a + 1 ≤ rank b :=
      (Classical.choose_spec (hm b)).2
        (rank a + 1) hstep
    omega

theorem exists_minimal_of_rank
    {α : Type u}
    (r : α → α → Prop)
    (rank : α → Nat)
    (hne : Nonempty α)
    (hs : ∀ a b,
      r a b → rank a < rank b) :
    ∃ z : α, ∀ y : α, ¬ r y z := by
  classical
  have aux :
      ∀ n : Nat,
        (∃ x : α, rank x ≤ n) →
        ∃ z : α, ∀ y : α, ¬ r y z := by
    intro n
    induction n with
    | zero =>
        intro h
        obtain ⟨x, hx⟩ := h
        refine ⟨x, ?_⟩
        intro y hy
        have hlt := hs y x hy
        omega
    | succ n ih =>
        intro h
        obtain ⟨x, hx⟩ := h
        by_cases hp : ∃ y : α, r y x
        · obtain ⟨y, hy⟩ := hp
          have hlt := hs y x hy
          exact ih ⟨y, by omega⟩
        · exact ⟨x, fun y hy => hp ⟨y, hy⟩⟩
  obtain ⟨x⟩ := hne
  exact aux (rank x) ⟨x, Nat.le_refl _⟩

theorem unique_first_of_bounded_past
    {α : Type u}
    (r : α → α → Prop)
    (hne : Nonempty α)
    (hd : CommonPast r)
    (hb : BoundedPast r) :
    ∃ z : α,
      FirstState r z ∧
      (∀ w : α, FirstState r w → w = z) := by
  obtain ⟨rank, hs⟩ :=
    (rank_iff_bounded_past r).mpr hb
  obtain ⟨z, hz⟩ :=
    exists_minimal_of_rank r rank hne hs
  have hf : FirstState r z := by
    intro x
    obtain ⟨c, hcz, hcx⟩ := hd z x
    cases hcz with
    | inl he =>
        simpa [he] using hcx
    | inr hc =>
        exact False.elim (hz c hc)
  refine ⟨z, hf, ?_⟩
  intro w hw
  cases hw z with
  | inl he =>
      exact he
  | inr hwz =>
      exact False.elim (hz w hwz)

theorem integer_arbitrarily_long_past
    (n : Nat) (x : Int) :
    PastChain
      (fun a b : Int => a < b) n x := by
  induction n generalizing x with
  | zero =>
      trivial
  | succ n ih =>
      change ∃ y : Int,
        y < x ∧
        PastChain
          (fun a b : Int => a < b) n y
      exact ⟨x - 1, by omega, ih (x - 1)⟩

theorem integer_past_not_bounded :
    ¬ BoundedPast
      (fun a b : Int => a < b) := by
  intro h
  obtain ⟨b, hb⟩ := h 0
  have hc :=
    integer_arbitrarily_long_past (b + 1) 0
  have hl := hb (b + 1) hc
  omega

theorem integer_no_first_state :
    ¬ ∃ z : Int,
      FirstState
        (fun a b : Int => a < b) z := by
  intro h
  obtain ⟨z, hz⟩ := h
  cases hz (z - 1) with
  | inl he =>
      omega
  | inr hl =>
      omega

theorem natural_past_bounded :
    BoundedPast
      (fun a b : Nat => a < b) := by
  apply (rank_iff_bounded_past _).mp
  exact ⟨id, fun a b h => h⟩

theorem natural_zero_first :
    FirstState
      (fun a b : Nat => a < b) 0 := by
  intro x
  by_cases h : x = 0
  · exact Or.inl h.symm
  · exact Or.inr (by omega)

end ZeroDayBoundedPast

#print axioms ZeroDayBoundedPast.chain_length_le_rank
#print axioms ZeroDayBoundedPast.bounded_has_max
#print axioms ZeroDayBoundedPast.rank_iff_bounded_past
#print axioms ZeroDayBoundedPast.exists_minimal_of_rank
#print axioms ZeroDayBoundedPast.unique_first_of_bounded_past
#print axioms ZeroDayBoundedPast.integer_arbitrarily_long_past
#print axioms ZeroDayBoundedPast.integer_past_not_bounded
#print axioms ZeroDayBoundedPast.integer_no_first_state
#print axioms ZeroDayBoundedPast.natural_past_bounded
#print axioms ZeroDayBoundedPast.natural_zero_first
