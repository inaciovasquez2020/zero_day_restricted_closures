import ZeroDayBoundedPast
import ZeroDayFiniteRecords

universe u

namespace ZeroDayCausalOrigin

open ZeroDayBoundedPast
open ZeroDayFiniteRecords

def FiniteAncestry {α : Type u}
    (r : α → α → Prop) : Prop :=
  ∀ x, ∃ N : Nat, ∃ slots : Fin N → α,
    ∀ y, r y x → ∃ i : Fin N, slots i = y

def Minimal {α : Type u}
    (r : α → α → Prop) (x : α) : Prop :=
  ∀ y, ¬ r y x

noncomputable def ancestorRecord
    {α : Type u} {N : Nat}
    (r : α → α → Prop)
    (slots : Fin N → α)
    (b : α) (i : Nat) : Bool := by
  classical
  exact if h : i < N
    then decide (r (slots ⟨i, h⟩) b)
    else false

theorem ancestorRecord_true_iff
    {α : Type u} {N : Nat}
    (r : α → α → Prop)
    (slots : Fin N → α)
    (b : α) (i : Nat)
    (hi : i < N) :
    ancestorRecord r slots b i = true ↔
      r (slots ⟨i, hi⟩) b := by
  classical
  simp [ancestorRecord, hi]

theorem finite_ancestry_bounded
    {α : Type u}
    (r : α → α → Prop)
    (hirr : ∀ a, ¬ r a a)
    (htrans : ∀ a b c, r a b → r b c → r a c)
    (hfin : FiniteAncestry r) :
    BoundedPast r := by
  intro x
  obtain ⟨N, slots, hcover⟩ := hfin x

  have aux : ∀ n b,
      (b = x ∨ r b x) →
      PastChain r n b →
      n ≤ tally (ancestorRecord r slots b) N := by
    intro n
    induction n with
    | zero =>
        intro b _ _
        exact Nat.zero_le _
    | succ n ih =>
        intro b hb hc
        change ∃ a, r a b ∧ PastChain r n a at hc
        obtain ⟨a, hab, hca⟩ := hc

        have hax : r a x := by
          cases hb with
          | inl he =>
              simpa [he] using hab
          | inr hbx =>
              exact htrans a b x hab hbx

        have hlt :
            tally (ancestorRecord r slots a) N <
            tally (ancestorRecord r slots b) N := by
          apply tally_strict

          · intro i hi hit
            have hpa :=
              (ancestorRecord_true_iff
                r slots a i hi).mp hit
            exact
              (ancestorRecord_true_iff
                r slots b i hi).mpr
                (htrans _ _ _ hpa hab)

          · obtain ⟨i, hslot⟩ := hcover a hax
            refine ⟨i.val, i.isLt, ?_, ?_⟩

            · cases hrec :
                ancestorRecord r slots a i.val with
              | false =>
                  rfl
              | true =>
                  have hh :=
                    (ancestorRecord_true_iff
                      r slots a i.val i.isLt).mp hrec
                  change r (slots i) a at hh
                  rw [hslot] at hh
                  exact False.elim (hirr a hh)

            · apply
                (ancestorRecord_true_iff
                  r slots b i.val i.isLt).mpr
              change r (slots i) b
              rw [hslot]
              exact hab

        have hle := ih a (Or.inr hax) hca
        omega

  refine ⟨N, ?_⟩
  intro n hn
  exact Nat.le_trans
    (aux n x (Or.inl rfl) hn)
    (tally_le_capacity (ancestorRecord r slots x) N)

theorem minimal_below_of_bounded_past
    {α : Type u}
    (r : α → α → Prop)
    (htrans : ∀ a b c, r a b → r b c → r a c)
    (hb : BoundedPast r)
    (x : α) :
    ∃ m, Minimal r m ∧ (m = x ∨ r m x) := by
  classical
  obtain ⟨rank, hs⟩ :=
    (rank_iff_bounded_past r).mpr hb

  have aux : ∀ n : Nat, ∀ y : α,
      rank y ≤ n →
      ∃ m, Minimal r m ∧ (m = y ∨ r m y) := by
    intro n
    induction n with
    | zero =>
        intro y hy
        refine ⟨y, ?_, Or.inl rfl⟩
        intro z hz
        have hh := hs z y hz
        omega
    | succ n ih =>
        intro y hy
        by_cases hp : ∃ z, r z y

        · obtain ⟨z, hz⟩ := hp
          have hlt := hs z y hz
          obtain ⟨m, hm, hbelow⟩ :=
            ih z (by omega)
          refine ⟨m, hm, Or.inr ?_⟩
          cases hbelow with
          | inl he =>
              simpa [he] using hz
          | inr hr =>
              exact htrans m z y hr hz

        · exact
            ⟨y, fun z hz => hp ⟨z, hz⟩,
              Or.inl rfl⟩

  exact aux (rank x) x (Nat.le_refl _)

theorem first_is_minimal
    {α : Type u}
    (r : α → α → Prop)
    (hb : BoundedPast r)
    (z : α)
    (hf : FirstState r z) :
    Minimal r z := by
  obtain ⟨rank, hs⟩ :=
    (rank_iff_bounded_past r).mpr hb
  intro y hy
  have hlt := hs y z hy
  cases hf y with
  | inl he =>
      rw [he] at hlt
      omega
  | inr hr =>
      have hreverse := hs z y hr
      omega

theorem unique_minimal_iff_first
    {α : Type u}
    (r : α → α → Prop)
    (htrans : ∀ a b c, r a b → r b c → r a c)
    (hb : BoundedPast r) :
    (∃ z, Minimal r z ∧
      ∀ w, Minimal r w → w = z) ↔
    (∃ z, FirstState r z) := by
  constructor

  · intro h
    obtain ⟨z, _, hu⟩ := h
    refine ⟨z, ?_⟩
    intro x
    obtain ⟨m, hm, hbelow⟩ :=
      minimal_below_of_bounded_past r htrans hb x
    have he := hu m hm
    simpa [he] using hbelow

  · intro h
    obtain ⟨z, hz⟩ := h
    refine ⟨z, first_is_minimal r hb z hz, ?_⟩
    intro w hw
    cases hz w with
    | inl he =>
        exact he.symm
    | inr hr =>
        exact False.elim (hw z hr)

theorem finite_ancestry_origin_iff
    {α : Type u}
    (r : α → α → Prop)
    (hne : Nonempty α)
    (hirr : ∀ a, ¬ r a a)
    (htrans : ∀ a b c, r a b → r b c → r a c)
    (hfin : FiniteAncestry r) :
    CommonPast r ↔
    (∃ z, Minimal r z ∧
      ∀ w, Minimal r w → w = z) := by
  have hb :=
    finite_ancestry_bounded r hirr htrans hfin
  constructor

  · intro hd
    obtain ⟨z, hz, _⟩ :=
      unique_first_of_bounded_past r hne hd hb
    exact
      (unique_minimal_iff_first r htrans hb).mpr
        ⟨z, hz⟩

  · intro hm
    obtain ⟨z, hz⟩ :=
      (unique_minimal_iff_first r htrans hb).mp hm
    intro a b
    exact ⟨z, hz a, hz b⟩

theorem sequential_growth_origin_iff
    (r : Nat → Nat → Prop)
    (hbirth : ∀ a b, r a b → a < b)
    (htrans : ∀ a b c, r a b → r b c → r a c) :
    FirstState r 0 ↔
      (∀ n : Nat, 0 < n → ∃ m, r m n) := by
  constructor

  · intro hf n hn
    cases hf n with
    | inl he =>
        omega
    | inr hr =>
        exact ⟨0, hr⟩

  · intro h
    have hb : BoundedPast r :=
      (rank_iff_bounded_past r).mp
        ⟨id, hbirth⟩

    intro n
    obtain ⟨m, hm, hbelow⟩ :=
      minimal_below_of_bounded_past r htrans hb n

    have hm0 : m = 0 := by
      by_cases he : m = 0
      · exact he
      · have hpos : 0 < m := by omega
        obtain ⟨k, hk⟩ := h m hpos
        exact False.elim (hm k hk)

    simpa [hm0] using hbelow

theorem sequential_growth_empty_birth_no_origin
    (r : Nat → Nat → Prop)
    (hbirth : ∀ a b, r a b → a < b)
    (n : Nat)
    (hn : 0 < n)
    (hempty : ∀ m, ¬ r m n) :
    ¬ ∃ z, FirstState r z := by
  intro h
  obtain ⟨z, hz⟩ := h

  have hz0 : z = 0 := by
    cases hz 0 with
    | inl he =>
        exact he
    | inr hr =>
        have hh := hbirth z 0 hr
        omega

  cases hz n with
  | inl he =>
      omega
  | inr hr =>
      exact hempty z hr

def OccupiedOrigin {α : Type u}
    (r : α → α → Prop)
    (occupied : α → Prop) (z : α) : Prop :=
  occupied z ∧
    ∀ x, occupied x → z = x ∨ r z x

theorem occupied_origin_iff_exclusion
    {α : Type u}
    (r : α → α → Prop)
    (occupied : α → Prop)
    (z : α) :
    OccupiedOrigin r occupied z ↔
    occupied z ∧
      ∀ x, ¬ (z = x ∨ r z x) → ¬ occupied x := by
  classical
  constructor

  · intro h
    exact ⟨h.1, fun x hn hx => hn (h.2 x hx)⟩

  · intro h
    refine ⟨h.1, ?_⟩
    intro x hx
    by_cases hf : z = x ∨ r z x
    · exact hf
    · exact False.elim (h.2 x hf hx)

theorem occupied_origins_disjoint
    {α : Type u}
    (r : α → α → Prop)
    (hirr : ∀ a, ¬ r a a)
    (htrans : ∀ a b c, r a b → r b c → r a c)
    (occupied : α → Prop)
    (z w : α)
    (hz : OccupiedOrigin r occupied z)
    (hw : OccupiedOrigin r occupied w) :
    z = w := by
  cases hz.2 w hw.1 with
  | inl he =>
      exact he
  | inr hzw =>
      cases hw.2 z hz.1 with
      | inl he =>
          exact he.symm
      | inr hwz =>
          exact False.elim
            (hirr z (htrans z w z hzw hwz))

def forkOrder (a b : Fin 3) : Prop :=
  a.val < 2 ∧ b.val = 2

theorem finite_ancestry_fork_counterexample :
    FiniteAncestry forkOrder ∧
    BoundedPast forkOrder ∧
    forkOrder 0 2 ∧ forkOrder 1 2 ∧
    ¬ CommonPast forkOrder ∧
    ¬ (∃ z, FirstState forkOrder z) := by

  have hirr : ∀ a, ¬ forkOrder a a := by
    intro a ha
    obtain ⟨h1, h2⟩ := ha
    omega

  have htrans : ∀ a b c,
      forkOrder a b → forkOrder b c →
      forkOrder a c := by
    intro a b c hab hbc
    exact ⟨hab.1, hbc.2⟩

  have hfin : FiniteAncestry forkOrder := by
    intro x
    refine ⟨3, fun i => i, ?_⟩
    intro y _
    exact ⟨y, rfl⟩

  have hnc : ¬ CommonPast forkOrder := by
    intro h
    obtain ⟨c, h0, h1⟩ :=
      h (0 : Fin 3) 1

    have hc0 : c = 0 := by
      cases h0 with
      | inl he =>
          exact he
      | inr hr =>
          have bad := hr.2
          change 0 = 2 at bad
          omega

    cases h1 with
    | inl he =>
        have bad : (0 : Fin 3) = 1 :=
          hc0.symm.trans he
        exact
          (by decide : (0 : Fin 3) ≠ 1) bad
    | inr hr =>
        have bad := hr.2
        change 1 = 2 at bad
        omega

  have hb :=
    finite_ancestry_bounded
      forkOrder hirr htrans hfin

  refine ⟨hfin, hb, ?_, ?_, hnc, ?_⟩

  · exact ⟨by decide, rfl⟩
  · exact ⟨by decide, rfl⟩
  · intro h
    obtain ⟨z, hz⟩ := h
    exact hnc (fun a b => ⟨z, hz a, hz b⟩)

def quadraticNumerator : Nat → Nat
  | 0 => 1
  | n + 1 =>
      quadraticNumerator n *
        ((n + 1) * (n + 3))

def quadraticDenominator : Nat → Nat
  | 0 => 1
  | n + 1 =>
      quadraticDenominator n *
        ((n + 2) * (n + 2))

theorem quadratic_denominator_positive :
    ∀ n, 0 < quadraticDenominator n := by
  intro n
  induction n with
  | zero =>
      decide
  | succ n ih =>
      change 0 < quadraticDenominator n *
        ((n + 2) * (n + 2))
      exact Nat.mul_pos ih
        (Nat.mul_pos (by omega) (by omega))

theorem quadratic_product_identity (n : Nat) :
    2 * (n + 1) * quadraticNumerator n =
      (n + 2) * quadraticDenominator n := by
  induction n with
  | zero =>
      rfl
  | succ n ih =>
      change
        2 * (n + 2) *
          (quadraticNumerator n *
            ((n + 1) * (n + 3))) =
        (n + 3) *
          (quadraticDenominator n *
            ((n + 2) * (n + 2)))
      calc
        _ = ((n + 2) * (n + 3)) *
              (2 * (n + 1) *
                quadraticNumerator n) := by
                  ac_rfl
        _ = ((n + 2) * (n + 3)) *
              ((n + 2) *
                quadraticDenominator n) := by
                  rw [ih]
        _ = _ := by ac_rfl

end ZeroDayCausalOrigin

#print axioms ZeroDayCausalOrigin.ancestorRecord_true_iff
#print axioms ZeroDayCausalOrigin.finite_ancestry_bounded
#print axioms ZeroDayCausalOrigin.minimal_below_of_bounded_past
#print axioms ZeroDayCausalOrigin.first_is_minimal
#print axioms ZeroDayCausalOrigin.unique_minimal_iff_first
#print axioms ZeroDayCausalOrigin.finite_ancestry_origin_iff
#print axioms ZeroDayCausalOrigin.sequential_growth_origin_iff
#print axioms ZeroDayCausalOrigin.sequential_growth_empty_birth_no_origin
#print axioms ZeroDayCausalOrigin.occupied_origin_iff_exclusion
#print axioms ZeroDayCausalOrigin.occupied_origins_disjoint
#print axioms ZeroDayCausalOrigin.finite_ancestry_fork_counterexample
#print axioms ZeroDayCausalOrigin.quadratic_denominator_positive
#print axioms ZeroDayCausalOrigin.quadratic_product_identity
