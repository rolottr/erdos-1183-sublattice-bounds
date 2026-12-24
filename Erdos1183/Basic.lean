module

public import Mathlib

/-!
# Erdős #1183: union/intersection-closed families of finite sets

A *u/i-closed family* is a finite family `F : Finset (Finset α)` of finite sets that contains
`A ∪ B` and `A ∩ B` whenever it contains `A` and `B`.  This file develops the lattice structure
of such a family at the set level: a least member `L`, the join-irreducible elements `Q`, and
the Birkhoff decomposition `A = L ∪ ⋃ {q ∈ Q | q ⊆ A}`.

Everything here is elementary set algebra; no chain-block assumption is made anywhere.
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

variable {α : Type*} [DecidableEq α]

/-- A finite family of finite sets closed under pairwise union and intersection. -/
def UIClosed (F : Finset (Finset α)) : Prop :=
  ∀ ⦃A : Finset α⦄, A ∈ F → ∀ ⦃B : Finset α⦄, B ∈ F → A ∪ B ∈ F ∧ A ∩ B ∈ F

/-- `L` is the least member of `F`. -/
def IsBot (F : Finset (Finset α)) (L : Finset α) : Prop := L ∈ F ∧ ∀ A ∈ F, L ⊆ A

/-- `U` is the greatest member of `F`. -/
def IsTop (F : Finset (Finset α)) (U : Finset α) : Prop := U ∈ F ∧ ∀ A ∈ F, A ⊆ U

namespace UIClosed

theorem union_mem {F : Finset (Finset α)} (hF : UIClosed F) {A B : Finset α}
    (hA : A ∈ F) (hB : B ∈ F) : A ∪ B ∈ F := (hF hA hB).1

theorem inter_mem {F : Finset (Finset α)} (hF : UIClosed F) {A B : Finset α}
    (hA : A ∈ F) (hB : B ∈ F) : A ∩ B ∈ F := (hF hA hB).2

/-- A nonempty finite subfamily has its union in the family. -/
theorem biUnion_mem {F : Finset (Finset α)} (hF : UIClosed F) {s : Finset (Finset α)}
    (hs : s ⊆ F) (hne : s.Nonempty) : s.biUnion id ∈ F := by
  induction s using Finset.induction_on with
  | empty => exact absurd hne (Finset.not_nonempty_empty)
  | insert a s ha ih =>
    by_cases h : s.Nonempty
    · have h1 : s.biUnion id ∈ F := ih (fun x hx => hs (Finset.mem_insert_of_mem hx)) h
      rw [Finset.biUnion_insert]
      exact hF.union_mem (hs (Finset.mem_insert_self a s)) h1
    · have h2 : s = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun x hx => h ⟨x, hx⟩
      subst h2
      have h3 : ({a} : Finset (Finset α)).biUnion id = a := by ext x; simp
      rw [Finset.insert_empty, h3]
      exact hs (Finset.mem_insert_self a _)

end UIClosed

/-- A nonempty u/i-closed family has a least member. -/
theorem exists_bot {F : Finset (Finset α)} (hF : UIClosed F) (h : F.Nonempty) :
    ∃ L : Finset α, L ∈ F ∧ ∀ A ∈ F, L ⊆ A := by
  have key : ∀ s : Finset (Finset α), s ⊆ F → s.Nonempty →
      ∃ L : Finset α, L ∈ F ∧ ∀ A ∈ s, L ⊆ A := by
    intro s
    induction s using Finset.induction_on with
    | empty => intro _ h; exact absurd h (Finset.not_nonempty_empty)
    | insert a s ha ih =>
      intro hsub hne
      by_cases hs : s.Nonempty
      · obtain ⟨L, hL, hLsub⟩ := ih (fun x hx => hsub (Finset.mem_insert_of_mem (b := a) hx)) hs
        refine ⟨L ∩ a, ?_, ?_⟩
        · exact (hF hL (hsub (Finset.mem_insert_self (α := Finset α) a s))).2
        · intro A hA
          rcases Finset.mem_insert.mp hA with hA | hA
          · exact hA ▸ Finset.inter_subset_right
          · exact Finset.inter_subset_left.trans (hLsub A hA)
      · have hs0 : s = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun x hx => hs ⟨x, hx⟩
        subst hs0
        refine ⟨a, hsub (Finset.mem_insert_self a ∅), fun A hA => ?_⟩
        rcases Finset.mem_insert.mp hA with hA | hA
        · exact hA ▸ Finset.Subset.rfl
        · exact absurd hA (Finset.notMem_empty A)
  exact key F (fun _ h => h) h

/-- A nonempty u/i-closed family has a greatest member. -/
theorem exists_top {F : Finset (Finset α)} (hF : UIClosed F) (h : F.Nonempty) :
    ∃ U : Finset α, U ∈ F ∧ ∀ A ∈ F, A ⊆ U := by
  have key : ∀ s : Finset (Finset α), s ⊆ F → s.Nonempty →
      ∃ U : Finset α, U ∈ F ∧ ∀ A ∈ s, A ⊆ U := by
    intro s
    induction s using Finset.induction_on with
    | empty => intro _ h; exact absurd h (Finset.not_nonempty_empty)
    | insert a s ha ih =>
      intro hsub hne
      by_cases hs : s.Nonempty
      · obtain ⟨U, hU, hUsub⟩ := ih (fun x hx => hsub (Finset.mem_insert_of_mem (b := a) hx)) hs
        refine ⟨U ∪ a, ?_, ?_⟩
        · exact (hF hU (hsub (Finset.mem_insert_self (α := Finset α) a s))).1
        · intro A hA
          rcases Finset.mem_insert.mp hA with hA | hA
          · exact hA ▸ Finset.subset_union_right
          · exact (hUsub A hA).trans Finset.subset_union_left
      · have hs0 : s = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun x hx => hs ⟨x, hx⟩
        subst hs0
        refine ⟨a, hsub (Finset.mem_insert_self a ∅), fun A hA => ?_⟩
        rcases Finset.mem_insert.mp hA with hA | hA
        · exact hA ▸ Finset.Subset.rfl
        · exact absurd hA (Finset.notMem_empty A)
  exact key F (fun _ h => h) h

/-- `q` is join-irreducible in `F` (with least member `L`): it is not `L`, and if `q = a ∪ b`
with `a, b ∈ F` then `q = a` or `q = b`. -/
def IsJI (F : Finset (Finset α)) (L : Finset α) (q : Finset α) : Prop :=
  q ≠ L ∧ ∀ a ∈ F, ∀ b ∈ F, q = a ∪ b → q = a ∨ q = b

/-- The poset of join-irreducible elements of `F`. -/
noncomputable def Q (F : Finset (Finset α)) (L : Finset α) : Finset (Finset α) :=
  F.filter (IsJI F L)

/-- The down-set of join-irreducibles below `A`. -/
noncomputable def below (F : Finset (Finset α)) (L A : Finset α) : Finset (Finset α) :=
  (Q F L).filter (fun q => q ⊆ A)

/-- The inverse Birkhoff map: a finite family of join-irreducibles is sent to `L` together
with the union of its members. -/
def Phi (L : Finset α) (I : Finset (Finset α)) : Finset α := L ∪ I.biUnion id

theorem Phi_union (L : Finset α) (I J : Finset (Finset α)) :
    Phi L (I ∪ J) = Phi L I ∪ Phi L J := by
  unfold Phi
  rw [Finset.union_biUnion, Finset.union_assoc L (I.biUnion id) (L ∪ J.biUnion id),
    Finset.union_left_comm (I.biUnion id) L (J.biUnion id),
    ← Finset.union_assoc L L (I.biUnion id ∪ J.biUnion id), Finset.union_self]

theorem Q_subset {F : Finset (Finset α)} {L : Finset α} : Q F L ⊆ F := by
  rw [Q]; exact Finset.filter_subset _ _

theorem mem_Q_iff {F : Finset (Finset α)} {L q : Finset α} :
    q ∈ Q F L ↔ (q ∈ F ∧ q ≠ L ∧ ∀ a ∈ F, ∀ b ∈ F, q = a ∪ b → q = a ∨ q = b) := by
  rw [Q, Finset.mem_filter]
  rfl

theorem mem_below_iff {F : Finset (Finset α)} {L A q : Finset α} :
    q ∈ below F L A ↔ (q ∈ Q F L ∧ q ⊆ A) := by
  rw [below, Finset.mem_filter]

theorem below_subset_Q {F : Finset (Finset α)} {L A : Finset α} : below F L A ⊆ Q F L :=
  Finset.filter_subset _ _

theorem Q.ne_bot {F : Finset (Finset α)} {L q : Finset α} (hq : q ∈ Q F L) : q ≠ L :=
  (mem_Q_iff.mp hq).2.1

theorem Q.mem {F : Finset (Finset α)} {L q : Finset α} (hq : q ∈ Q F L) : q ∈ F :=
  (mem_Q_iff.mp hq).1

/-- Join-irreducible elements are join-prime: if `q ⊆ a ∪ b` then `q ⊆ a` or `q ⊆ b`. -/
theorem Q.prime {F : Finset (Finset α)} (hF : UIClosed F) {L q : Finset α} (hq : q ∈ Q F L)
    {a b : Finset α} (ha : a ∈ F) (hb : b ∈ F) (hsub : q ⊆ a ∪ b) :
    q ⊆ a ∨ q ⊆ b := by
  obtain ⟨hmem, -, hji⟩ := mem_Q_iff.mp hq
  have hqeq : q = (q ∩ a) ∪ (q ∩ b) := by
    ext x
    constructor
    · intro hx
      rcases Finset.mem_union.mp (hsub hx) with h | h
      · exact Finset.mem_union_left _ (Finset.mem_inter.mpr ⟨hx, h⟩)
      · exact Finset.mem_union_right _ (Finset.mem_inter.mpr ⟨hx, h⟩)
    · intro h
      rcases Finset.mem_union.mp h with h | h
      · exact (Finset.mem_inter.mp h).1
      · exact (Finset.mem_inter.mp h).1
  rcases hji _ (hF.inter_mem hmem ha) _ (hF.inter_mem hmem hb) hqeq with h | h
  · exact Or.inl (by rw [h]; exact Finset.inter_subset_right)
  · exact Or.inr (by rw [h]; exact Finset.inter_subset_right)

/-- If a join-irreducible lies below the union of `L` and a finite family of
join-irreducibles, it lies below one of them. -/
theorem exists_le_of_le_biUnion {F : Finset (Finset α)} (hF : UIClosed F) {L : Finset α}
    (hL : IsBot F L) {J : Finset (Finset α)} (hJ : J ⊆ Q F L) {q : Finset α} (hq : q ∈ Q F L)
    (hsub : q ⊆ L ∪ J.biUnion id) : ∃ j ∈ J, q ⊆ j := by
  induction J using Finset.induction_on with
  | empty =>
    simp only [Finset.biUnion_empty, Finset.union_empty] at hsub
    exact absurd (Finset.Subset.antisymm hsub (hL.2 q (Q.mem hq))) (Q.ne_bot hq)
  | insert j J hj ih =>
    have hJQ : J ⊆ Q F L := fun x hx => hJ (Finset.mem_insert_of_mem hx)
    have hX : L ∪ J.biUnion id ∈ F := by
      by_cases h : J.Nonempty
      · exact hF.union_mem hL.1 (UIClosed.biUnion_mem hF (hJQ.trans Q_subset) h)
      · have h2 : J = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun x hx => h ⟨x, hx⟩
        subst h2
        simp only [Finset.biUnion_empty, Finset.union_empty]
        exact hL.1
    rw [Finset.biUnion_insert] at hsub
    have hsub' : q ⊆ (L ∪ J.biUnion id) ∪ j := by
      rw [Finset.union_assoc, Finset.union_comm (J.biUnion id) j]; exact hsub
    rcases Q.prime hF hq hX (Q_subset (hJ (Finset.mem_insert_self j J))) hsub' with h | h
    · obtain ⟨j', hj', hle⟩ := ih hJQ h
      exact ⟨j', Finset.mem_insert_of_mem hj', hle⟩
    · exact ⟨j, Finset.mem_insert_self j J, h⟩

/-- **Birkhoff decomposition (set level).**  Every member of a u/i-closed family with least
member `L` is `L` together with the union of the join-irreducibles it contains. -/
theorem decomp {F : Finset (Finset α)} (hF : UIClosed F) {L : Finset α} (hL : IsBot F L) :
    ∀ (n : ℕ) (A : Finset α), A ∈ F → A.card ≤ n → Phi L (below F L A) = A := by
  intro n
  induction n with
  | zero =>
    intro A hA hc
    have hA0 : A = ∅ := Finset.card_eq_zero.mp (Nat.le_zero.mp hc)
    subst hA0
    have hbot : L = ∅ := Finset.subset_empty.mp (hL.2 _ hA)
    have hfilt : below F L (∅ : Finset α) = ∅ := by
      rw [below, Finset.eq_empty_iff_forall_notMem]
      intro q hq'
      obtain ⟨hQ, hsub⟩ := Finset.mem_filter.mp hq'
      rw [← hbot] at hsub
      exact absurd (Finset.Subset.antisymm hsub (hL.2 q (Q.mem hQ))) (Q.ne_bot hQ)
    rw [hfilt]
    simp [Phi, hbot]
  | succ n ih =>
    intro A hA hc
    by_cases hqA : A ∈ Q F L
    · have h1 : A ⊆ Phi L (below F L A) := by
        rw [Phi]
        exact Finset.Subset.trans
          (Finset.subset_biUnion_of_mem id (mem_below_iff.mpr ⟨hqA, le_rfl⟩))
          Finset.subset_union_right
      refine Finset.Subset.antisymm ?_ h1
      intro x hx
      rw [Phi] at hx
      rcases Finset.mem_union.mp hx with h | h
      · exact hL.2 A hA h
      · obtain ⟨q, hq', hxq⟩ := Finset.mem_biUnion.mp h
        exact (mem_below_iff.mp hq').2 hxq
    by_cases hLb : A = L
    · have hfilt : below F L L = ∅ := by
        rw [below, Finset.eq_empty_iff_forall_notMem]
        intro q hq'
        obtain ⟨hQ, hsub⟩ := Finset.mem_filter.mp hq'
        exact Q.ne_bot hQ (Finset.Subset.antisymm hsub (hL.2 q (Q.mem hQ)))
      rw [hLb, hfilt]
      simp [Phi, ← hLb]
    · rw [mem_Q_iff] at hqA
      push Not at hqA
      obtain ⟨a, ha, b, hb, heq, hne1, hne2⟩ := hqA hA hLb
      have ha' : A ∩ a ∈ F := hF.inter_mem hA ha
      have hb' : A ∩ b ∈ F := hF.inter_mem hA hb
      have hxa : ∀ x ∈ A, x ∈ a ∨ x ∈ b := by
        intro x hx
        rw [heq] at hx
        exact Finset.mem_union.mp hx
      have hunion : A ∩ a ∪ A ∩ b = A := by
        ext x
        constructor
        · intro h
          rcases Finset.mem_union.mp h with h | h
          · exact (Finset.mem_inter.mp h).1
          · exact (Finset.mem_inter.mp h).1
        · intro hx
          rcases hxa x hx with h | h
          · exact Finset.mem_union_left _ (Finset.mem_inter.mpr ⟨hx, h⟩)
          · exact Finset.mem_union_right _ (Finset.mem_inter.mpr ⟨hx, h⟩)
      have hssa : A ∩ a ⊂ A := by
        refine ⟨Finset.inter_subset_left, fun h => hne1 ?_⟩
        have h1 : A ⊆ a := h.trans Finset.inter_subset_right
        have h2 : a ⊆ A := by
          intro x hx
          rw [heq]
          exact Finset.mem_union_left b hx
        exact Finset.Subset.antisymm h1 h2
      have hssb : A ∩ b ⊂ A := by
        refine ⟨Finset.inter_subset_left, fun h => hne2 ?_⟩
        have h1 : A ⊆ b := h.trans Finset.inter_subset_right
        have h2 : b ⊆ A := by
          intro x hx
          rw [heq]
          exact Finset.mem_union_right a hx
        exact Finset.Subset.antisymm h1 h2
      have hca : (A ∩ a).card ≤ n :=
        Nat.le_of_lt_succ (Nat.lt_of_lt_of_le (Finset.card_lt_card hssa) hc)
      have hcb : (A ∩ b).card ≤ n :=
        Nat.le_of_lt_succ (Nat.lt_of_lt_of_le (Finset.card_lt_card hssb) hc)
      have hIa := ih _ ha' hca
      have hIb := ih _ hb' hcb
      have hI : below F L A = below F L (A ∩ a) ∪ below F L (A ∩ b) := by
        ext q
        rw [Finset.mem_union, mem_below_iff, mem_below_iff, mem_below_iff]
        constructor
        · rintro ⟨hQ, hsub⟩
          rcases Q.prime hF hQ ha' hb' (by rw [hunion]; exact hsub) with h | h
          · exact Or.inl ⟨hQ, h⟩
          · exact Or.inr ⟨hQ, h⟩
        · rintro (⟨hQ, h⟩ | ⟨hQ, h⟩)
          · exact ⟨hQ, h.trans Finset.inter_subset_left⟩
          · exact ⟨hQ, h.trans Finset.inter_subset_left⟩
      rw [hI, Phi_union, hIa, hIb]
      exact hunion

/-- The Birkhoff decomposition in fuel-free form. -/
theorem decomp' {F : Finset (Finset α)} (hF : UIClosed F) {L : Finset α} (hL : IsBot F L)
    {A : Finset α} (hA : A ∈ F) : Phi L (below F L A) = A :=
  decomp hF hL A.card A hA (Nat.le_refl _)

end Erdos1183
