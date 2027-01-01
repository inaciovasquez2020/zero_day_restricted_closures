import ZeroDayBoundedPast

universe u

namespace ZeroDayFiniteRecords

open ZeroDayBoundedPast

def bitWeight (b : Bool) : Nat :=
  if b then 1 else 0

def tally (p : Nat → Bool) : Nat → Nat
  | 0 => 0
  | Nat.succ n =>
      tally p n + bitWeight (p n)

theorem bitWeight_le_one (b : Bool) :
    bitWeight b ≤ 1 := by
  cases b <;> simp [bitWeight]

theorem bitWeight_mono
    (a b : Bool)
    (h : a = true → b = true) :
    bitWeight a ≤ bitWeight b := by
  cases a <;> cases b <;>
    simp [bitWeight] at *

theorem tally_le_capacity
    (p : Nat → Bool) :
    ∀ n, tally p n ≤ n := by
  intro n
  induction n with
  | zero =>
      simp [tally]
  | succ n ih =>
      have hb := bitWeight_le_one (p n)
      change tally p n + bitWeight (p n) ≤ n + 1
      omega

theorem tally_mono
    (p q : Nat → Bool) :
    ∀ n,
      (∀ i, i < n →
        p i = true → q i = true) →
      tally p n ≤ tally q n := by

  intro n
  induction n with
  | zero =>
      intro h
      simp [tally]

  | succ n ih =>
      intro h

      have hm : ∀ i, i < n →
          p i = true → q i = true := by
        intro i hi hp
        exact h i (by omega) hp

      have hc := ih hm

      have hb :=
        bitWeight_mono
          (p n) (q n)
          (h n (by omega))

      change
        tally p n + bitWeight (p n) ≤
        tally q n + bitWeight (q n)

      omega

theorem tally_strict
    (p q : Nat → Bool) :
    ∀ n,
      (∀ i, i < n →
        p i = true → q i = true) →
      (∃ i, i < n ∧
        p i = false ∧ q i = true) →
      tally p n < tally q n := by

  intro n
  induction n with

  | zero =>
      intro h hex
      obtain ⟨i, hi, hp, hq⟩ := hex
      omega

  | succ n ih =>
      intro h hex

      have hm : ∀ i, i < n →
          p i = true → q i = true := by
        intro i hi hp
        exact h i (by omega) hp

      have hc := tally_mono p q n hm

      have hb :=
        bitWeight_mono
          (p n) (q n)
          (h n (by omega))

      obtain ⟨i, hi, hp, hq⟩ := hex

      by_cases he : i = n

      · subst i

        have hp0 : bitWeight (p n) = 0 := by
          simp [bitWeight, hp]

        have hq1 : bitWeight (q n) = 1 := by
          simp [bitWeight, hq]

        change
          tally p n + bitWeight (p n) <
          tally q n + bitWeight (q n)

        omega

      · have hi' : i < n := by omega

        have hlt :=
          ih hm ⟨i, hi', hp, hq⟩

        change
          tally p n + bitWeight (p n) <
          tally q n + bitWeight (q n)

        omega

def PermanentGrowth
    {α : Type u}
    (r : α → α → Prop)
    (C : Nat)
    (record : α → Nat → Bool) : Prop :=
  ∀ a b, r a b →
    (∀ i, i < C →
      record a i = true →
      record b i = true) ∧
    (∃ i, i < C ∧
      record a i = false ∧
      record b i = true)

theorem permanent_records_rank
    {α : Type u}
    (r : α → α → Prop)
    (C : Nat)
    (record : α → Nat → Bool)
    (h : PermanentGrowth r C record) :
    ∀ a b, r a b →
      tally (record a) C <
      tally (record b) C := by

  intro a b hab

  obtain ⟨hm, hn⟩ := h a b hab

  exact tally_strict
    (record a) (record b) C hm hn

theorem finite_records_chain_bound
    {α : Type u}
    (r : α → α → Prop)
    (C : Nat)
    (record : α → Nat → Bool)
    (h : PermanentGrowth r C record) :
    ∀ n x, PastChain r n x → n ≤ C := by

  intro n x hc

  have hr :=
    permanent_records_rank r C record h

  have hb :=
    chain_length_le_rank r
      (fun y => tally (record y) C)
      hr n x hc

  exact Nat.le_trans hb
    (tally_le_capacity (record x) C)

theorem finite_records_unique_origin
    {α : Type u}
    (r : α → α → Prop)
    (C : Nat)
    (record : α → Nat → Bool)
    (hne : Nonempty α)
    (hd : CommonPast r)
    (h : PermanentGrowth r C record) :
    ∃ z : α,
      FirstState r z ∧
      (∀ w : α, FirstState r w → w = z) := by

  have hb : BoundedPast r := by
    intro x
    exact ⟨C, fun n hn =>
      finite_records_chain_bound
        r C record h n x hn⟩

  exact unique_first_of_bounded_past
    r hne hd hb

def parityBit (x : Int) : Bool :=
  decide (x % 2 = 0)

theorem parity_flips (x : Int) :
    parityBit (x + 1) =
      !(parityBit x) := by

  unfold parityBit

  by_cases h : x % 2 = 0

  · have h' : (x + 1) % 2 ≠ 0 := by omega
    simp [h, h']

  · have h' : (x + 1) % 2 = 0 := by omega
    simp [h, h']

theorem parity_changes (x : Int) :
    parityBit (x + 1) ≠ parityBit x := by

  rw [parity_flips]

  cases parityBit x <;> decide

theorem one_bit_memory_counterexample :
    ∃ m : Int → Bool,

      (∀ x, m (x + 1) = !(m x)) ∧

      (∀ x, m (x + 1) ≠ m x) ∧

      (¬ BoundedPast
        (fun a b : Int => a < b)) ∧

      (¬ ∃ z : Int,
        FirstState
          (fun a b : Int => a < b) z) := by

  exact ⟨
    parityBit,
    parity_flips,
    parity_changes,
    integer_past_not_bounded,
    integer_no_first_state
  ⟩

def prefixRecords {C : Nat}
    (x : Fin (C + 1))
    (i : Nat) : Bool :=
  decide (i < x.val)

theorem prefix_records_growth (C : Nat) :
    PermanentGrowth
      (fun a b : Fin (C + 1) =>
        a.val < b.val)
      C
      prefixRecords := by

  intro a b hab

  constructor

  · intro i hi hp

    change decide (i < a.val) = true at hp

    have hia : i < a.val :=
      of_decide_eq_true hp

    change decide (i < b.val) = true

    exact decide_eq_true (by omega)

  · have hb := b.isLt

    refine ⟨a.val, by omega, ?_, ?_⟩

    · simp [prefixRecords]

    · simp [prefixRecords, hab]

theorem one_slot_growth_nonvacuous :
    ∃ a b : Fin 2, a.val < b.val := by

  exact ⟨0, 1, by decide⟩

end ZeroDayFiniteRecords

#print axioms ZeroDayFiniteRecords.bitWeight_le_one
#print axioms ZeroDayFiniteRecords.bitWeight_mono
#print axioms ZeroDayFiniteRecords.tally_le_capacity
#print axioms ZeroDayFiniteRecords.tally_mono
#print axioms ZeroDayFiniteRecords.tally_strict
#print axioms ZeroDayFiniteRecords.permanent_records_rank
#print axioms ZeroDayFiniteRecords.finite_records_chain_bound
#print axioms ZeroDayFiniteRecords.finite_records_unique_origin
#print axioms ZeroDayFiniteRecords.parity_flips
#print axioms ZeroDayFiniteRecords.parity_changes
#print axioms ZeroDayFiniteRecords.one_bit_memory_counterexample
#print axioms ZeroDayFiniteRecords.prefix_records_growth
#print axioms ZeroDayFiniteRecords.one_slot_growth_nonvacuous
