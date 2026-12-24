module

public import Mathlib

public import Erdos1183.Basic

/-!
# Down-sets, weights and maximal join-irreducibles

For a u/i-closed family `F` with least member `L`, the map `I ↦ Phi L I` is a bijection between
the down-sets of the join-irreducibles `Q` and the members of `F`, and it is a lattice
isomorphism.  Each join-irreducible `q` owns a nonempty private set `D q` of elements (those of
`q` lying neither in `L` nor in a smaller join-irreducible); the private sets are pairwise
disjoint, and `|Phi L I| = |L| + ∑_{q ∈ I} |D q|`.
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

variable {α : Type*} [DecidableEq α]

/-- A down-set of join-irreducibles. -/
def Downset (F : Finset (Finset α)) (L : Finset α) (I : Finset (Finset α)) : Prop :=
  I ⊆ Q F L ∧ ∀ q ∈ I, ∀ p ∈ Q F L, p ⊆ q → p ∈ I

theorem below_downset {F : Finset (Finset α)} {L A : Finset α} (_hA : A ∈ F) :
    Downset F L (below F L A) :=
  ⟨below_subset_Q, fun _ hq _ hp hsub =>
    mem_below_iff.mpr ⟨hp, hsub.trans (mem_below_iff.mp hq).2⟩⟩

theorem Phi_mem {F : Finset (Finset α)} (hF : UIClosed F) {L : Finset α} (hL : IsBot F L)
    {I : Finset (Finset α)} (hI : I ⊆ Q F L) : Phi L I ∈ F := by
  unfold Phi
  by_cases h : I.Nonempty
  · exact hF.union_mem hL.1 (UIClosed.biUnion_mem hF (hI.trans Q_subset) h)
  · have h2 : I = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun x hx => h ⟨x, hx⟩
    subst h2
    simp only [Finset.biUnion_empty, Finset.union_empty]
    exact hL.1

/-- The Birkhoff map is injective on down-sets; equivalently, the down-set is recovered from
the member it produces. -/
theorem I_of_Phi {F : Finset (Finset α)} (hF : UIClosed F) {L : Finset α} (hL : IsBot F L)
    {I : Finset (Finset α)} (hI : Downset F L I) : below F L (Phi L I) = I := by
  ext q
  rw [mem_below_iff]
  constructor
  · rintro ⟨hQ, hsub⟩
    obtain ⟨j, hj, hle⟩ := exists_le_of_le_biUnion hF hL hI.1 hQ hsub
    exact hI.2 j hj q hQ hle
  · intro hq
    refine ⟨hI.1 hq, ?_⟩
    unfold Phi
    exact Finset.Subset.trans (Finset.subset_biUnion_of_mem id hq)
      Finset.subset_union_right

theorem Phi_inj {F : Finset (Finset α)} (hF : UIClosed F) {L : Finset α} (hL : IsBot F L)
    {I J : Finset (Finset α)} (hI : Downset F L I) (hJ : Downset F L J)
    (h : Phi L I = Phi L J) : I = J := by
  rw [← I_of_Phi hF hL hI, ← I_of_Phi hF hL hJ, h]

/-- The Birkhoff map preserves intersections (on down-sets). -/
theorem Phi_inter {F : Finset (Finset α)} (hF : UIClosed F) {L : Finset α} (hL : IsBot F L)
    {I J : Finset (Finset α)} (hI : Downset F L I) (hJ : Downset F L J) :
    Phi L I ∩ Phi L J = Phi L (I ∩ J) := by
  unfold Phi
  ext x
  simp only [Finset.mem_inter, Finset.mem_union, Finset.mem_biUnion]
  constructor
  · intro hx
    rcases hx with ⟨(hxL | ⟨a, ha, hxa⟩), (hxL' | ⟨b, hb, hxb⟩)⟩
    · exact Or.inl hxL
    · exact Or.inl hxL
    · exact Or.inl hxL'
    · by_cases hxL : x ∈ L
      · exact Or.inl hxL
      · have hab : a ∩ b ∈ F := hF.inter_mem (Q.mem (hI.1 ha)) (Q.mem (hJ.1 hb))
        have hxint : x ∈ a ∩ b := Finset.mem_inter.mpr ⟨hxa, hxb⟩
        have hd : Phi L (below F L (a ∩ b)) = a ∩ b := decomp' hF hL hab
        rw [← hd, Phi] at hxint
        rcases Finset.mem_union.mp hxint with h | h
        · exact absurd h hxL
        · obtain ⟨q, hq, hxq⟩ := Finset.mem_biUnion.mp h
          obtain ⟨hQ, hsub⟩ := mem_below_iff.mp hq
          have hqa : q ⊆ a := hsub.trans Finset.inter_subset_left
          have hqb : q ⊆ b := hsub.trans Finset.inter_subset_right
          exact Or.inr ⟨q, ⟨hI.2 a ha q hQ hqa, hJ.2 b hb q hQ hqb⟩, hxq⟩
  · intro hx
    rcases hx with (hxL | ⟨q, ⟨hq1, hq2⟩, hxq⟩)
    · exact ⟨Or.inl hxL, Or.inl hxL⟩
    · exact ⟨Or.inr ⟨q, hq1, hxq⟩, Or.inr ⟨q, hq2, hxq⟩⟩

/-- Minimal join-irreducible containing a given element (below a given one). -/
theorem exists_minimal {F : Finset (Finset α)} {L : Finset α} :
    ∀ (n : ℕ) (p : Finset α), p ∈ Q F L → p.card ≤ n → ∀ x ∈ p, x ∉ L →
      ∃ p' ∈ Q F L, p' ⊆ p ∧ x ∈ p' ∧
        ∀ p'' ∈ Q F L, p'' ⊆ p' → p'' ≠ p' → x ∉ p'' := by
  intro n
  induction n with
  | zero =>
    intro p hp hc x hx _
    have h0 : p = ∅ := Finset.card_eq_zero.mp (Nat.le_zero.mp hc)
    subst h0
    exact absurd hx (Finset.notMem_empty x)
  | succ n ih =>
    intro p hp hc x hx hxL
    by_cases h : ∃ p'' ∈ Q F L, p'' ⊆ p ∧ p'' ≠ p ∧ x ∈ p''
    · obtain ⟨p'', hp'', hsub, hne, hx''⟩ := h
      have hlt : p''.card < p.card :=
        Finset.card_lt_card ⟨hsub, fun hback => hne (Finset.Subset.antisymm hsub hback)⟩
      obtain ⟨p', hp', hle, hx', hmin⟩ :=
        ih p'' hp'' (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le hlt hc)) x hx'' hxL
      exact ⟨p', hp', hle.trans hsub, hx', hmin⟩
    · refine ⟨p, hp, Finset.Subset.rfl, hx, ?_⟩
      intro p'' hp'' hsub hne hx''
      exact h ⟨p'', hp'', hsub, hne, hx''⟩

/-- The join-irreducibles strictly below `q`. -/
noncomputable def Low (F : Finset (Finset α)) (L q : Finset α) : Finset (Finset α) :=
  (Q F L).filter (fun p => p ⊆ q ∧ p ≠ q)

theorem Low_subset_Q {F : Finset (Finset α)} {L q : Finset α} : Low F L q ⊆ Q F L :=
  Finset.filter_subset _ _

theorem mem_Low_iff {F : Finset (Finset α)} {L p q : Finset α} :
    p ∈ Low F L q ↔ (p ∈ Q F L ∧ p ⊆ q ∧ p ≠ q) := by
  rw [Low, Finset.mem_filter]

/-- The private set of a join-irreducible `q`: the elements of `q` that lie neither in `L`
nor in a strictly smaller join-irreducible. -/
noncomputable def D (F : Finset (Finset α)) (L q : Finset α) : Finset α :=
  q \ (L ∪ (Low F L q).biUnion id)

/-- The weight of a join-irreducible: the size of its private set. -/
noncomputable def w (F : Finset (Finset α)) (L q : Finset α) : ℕ := (D F L q).card

theorem mem_D_iff {F : Finset (Finset α)} {L q : Finset α} {x : α} :
    x ∈ D F L q ↔ (x ∈ q ∧ x ∉ L ∧ ∀ p ∈ Q F L, p ⊆ q → p ≠ q → x ∉ p) := by
  unfold D
  constructor
  · intro hx
    obtain ⟨hxq, hxr⟩ := Finset.mem_sdiff.mp hx
    refine ⟨hxq, fun hLx => hxr (Finset.mem_union_left _ hLx), ?_⟩
    intro p hp hsub hne hxp
    exact hxr (Finset.mem_union_right _
      (Finset.mem_biUnion.mpr ⟨p, mem_Low_iff.mpr ⟨hp, hsub, hne⟩, hxp⟩))
  · rintro ⟨hxq, hxL, hmin⟩
    refine Finset.mem_sdiff.mpr ⟨hxq, ?_⟩
    intro hx
    rcases Finset.mem_union.mp hx with h | h
    · exact hxL h
    · obtain ⟨p, hp, hxp⟩ := Finset.mem_biUnion.mp h
      obtain ⟨hpQ, hsub, hne⟩ := mem_Low_iff.mp hp
      exact hmin p hpQ hsub hne hxp

theorem D_subset {F : Finset (Finset α)} {L q : Finset α} : D F L q ⊆ q := Finset.sdiff_subset

/-- **Every join-irreducible has positive weight.** -/
theorem w_pos {F : Finset (Finset α)} (hF : UIClosed F) {L q : Finset α} (hL : IsBot F L)
    (hq : q ∈ Q F L) : 1 ≤ w F L q := by
  unfold w
  rw [Nat.one_le_iff_ne_zero]
  intro hcard
  have hsub : q ⊆ L ∪ (Low F L q).biUnion id := by
    have hempty : D F L q = ∅ := Finset.card_eq_zero.mp hcard
    unfold D at hempty
    exact Finset.sdiff_eq_empty_iff_subset.mp hempty
  obtain ⟨j, hj, hle⟩ := exists_le_of_le_biUnion hF hL Low_subset_Q hq hsub
  obtain ⟨-, hsub'', hne⟩ := mem_Low_iff.mp hj
  exact hne (Finset.Subset.antisymm hsub'' hle)

theorem D_disj_L {F : Finset (Finset α)} {L q : Finset α} : Disjoint (D F L q) L := by
  rw [Finset.disjoint_left]
  intro x hx hLx
  exact (mem_D_iff.mp hx).2.1 hLx

theorem D_disj_low {F : Finset (Finset α)} {L p q : Finset α} (hp : p ∈ Q F L)
    (hsub : p ⊆ q) (hne : p ≠ q) : Disjoint (D F L q) p := by
  rw [Finset.disjoint_left]
  intro x hx hxp
  exact (mem_D_iff.mp hx).2.2 p hp hsub hne hxp

/-- If an element lies in the private sets of two join-irreducibles, the first is below the
second. -/
theorem D_le {F : Finset (Finset α)} (hF : UIClosed F) {L p q : Finset α} (hL : IsBot F L)
    (hp : p ∈ Q F L) (hq : q ∈ Q F L) {y : α} (hy1 : y ∈ D F L p) (hy2 : y ∈ D F L q) :
    p ⊆ q := by
  have hpqF : p ∩ q ∈ F := hF.inter_mem (Q.mem hp) (Q.mem hq)
  have hyF : y ∈ p ∩ q := Finset.mem_inter.mpr ⟨D_subset hy1, D_subset hy2⟩
  have hyL : y ∉ L := (mem_D_iff.mp hy1).2.1
  have hd : Phi L (below F L (p ∩ q)) = p ∩ q := decomp' hF hL hpqF
  rw [← hd, Phi] at hyF
  rcases Finset.mem_union.mp hyF with h | h
  · exact absurd h hyL
  · obtain ⟨r, hr, hyr⟩ := Finset.mem_biUnion.mp h
    obtain ⟨hrQ, hrsub⟩ := mem_below_iff.mp hr
    have hrp : r ⊆ p := hrsub.trans Finset.inter_subset_left
    by_cases hrne : r = p
    · rw [hrne] at hrsub
      exact hrsub.trans Finset.inter_subset_right
    · exact absurd hyr ((mem_D_iff.mp hy1).2.2 r hrQ hrp hrne)

/-- **Private sets of distinct join-irreducibles are disjoint.** -/
theorem D_disj {F : Finset (Finset α)} (hF : UIClosed F) {L p q : Finset α} (hL : IsBot F L)
    (hp : p ∈ Q F L) (hq : q ∈ Q F L) (hne : p ≠ q) : Disjoint (D F L p) (D F L q) := by
  rw [Finset.disjoint_left]
  intro x hxp hxq
  exact hne (Finset.Subset.antisymm (D_le hF hL hp hq hxp hxq) (D_le hF hL hq hp hxq hxp))

/-- For a down-set, the Birkhoff image is the bottom plus the private sets of its members. -/
theorem Phi_eq {F : Finset (Finset α)} {L : Finset α} {I : Finset (Finset α)}
    (hI : Downset F L I) : Phi L I = L ∪ I.biUnion (D F L) := by
  unfold Phi
  apply Finset.Subset.antisymm
  · intro x hx
    rcases Finset.mem_union.mp hx with h | h
    · exact Finset.mem_union_left _ h
    · obtain ⟨j, hj, hxj⟩ := Finset.mem_biUnion.mp h
      by_cases hxL : x ∈ L
      · exact Finset.mem_union_left _ hxL
      · obtain ⟨j', hj'Q, hle, hxj', hmin⟩ :=
          exists_minimal j.card j (hI.1 hj) (Nat.le_refl _) x hxj hxL
        exact Finset.mem_union_right _
          (Finset.mem_biUnion.mpr ⟨j', hI.2 j hj j' hj'Q hle, mem_D_iff.mpr ⟨hxj', hxL, hmin⟩⟩)
  · intro x hx
    rcases Finset.mem_union.mp hx with h | h
    · exact Finset.mem_union_left _ h
    · obtain ⟨j, hj, hxj⟩ := Finset.mem_biUnion.mp h
      exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨j, hj, D_subset hxj⟩)

/-- **The weight decomposition of the cardinality**: `|Phi L I| = |L| + ∑_{q ∈ I} |D q|`. -/
theorem card_Phi {F : Finset (Finset α)} (hF : UIClosed F) {L : Finset α} (hL : IsBot F L)
    {I : Finset (Finset α)} (hI : Downset F L I) :
    (Phi L I).card = L.card + ∑ q ∈ I, w F L q := by
  rw [Phi_eq hI, Finset.card_union_of_disjoint, Finset.card_biUnion]
  · congr 1
  · rw [Finset.pairwiseDisjoint_iff]
    intro i hi j hj hne
    by_contra hij
    obtain ⟨x, hx⟩ := hne
    obtain ⟨hxi, hxj⟩ := Finset.mem_inter.mp hx
    exact Finset.disjoint_left.mp (D_disj hF hL (hI.1 hi) (hI.1 hj) hij) hxi hxj
  · rw [Finset.disjoint_biUnion_right]
    intro j hj
    exact (D_disj_L).symm

theorem Phi_mono {F : Finset (Finset α)} (hF : UIClosed F) {L : Finset α} (hL : IsBot F L)
    {I J : Finset (Finset α)} (hI : Downset F L I) (hJ : Downset F L J) (hsub : I ⊆ J) :
    (Phi L I).card ≤ (Phi L J).card := by
  rw [card_Phi hF hL hI, card_Phi hF hL hJ]
  exact Nat.add_le_add le_rfl (Finset.sum_le_sum_of_subset hsub)

end Erdos1183
