module

public import Mathlib

public import Erdos1183.Product

/-!
# The `×2` doubling construction on the isolated `d = 3` cluster

The isolated two-scale Paley cluster (K1 parity) of length `L` has colour-rank set

`td3 L = {11 j | j < L + 3} ∪ {off + 11 j | off ∈ {18, 20, 21, 26}, j < L}`.

Its closed family is the **core × top-cube** product: a 7-block core chain
`0, 11, 18, 20, 21, 22, 26, 33` (block sizes `11, 7, 2, 1, 1, 4, 7`), nine core masks
`{0,1,3,7,15,23,31,63,127}` (the eight chain prefixes plus one equal-sum alias), and the full
cube on the `L − 1` top blocks of size `11`.  We prove `9 · 2 ^ (L − 1) ≤ H (td3 L)` for every
`L ≥ 2` — the lower bound behind the `×2` table rows (`H/2 ^ (L+d-1) = 1.125`).
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

/-! ### Block families -/

/-- For pairwise disjoint blocks, the block-union map preserves intersections. -/
theorem biUnion_inter_of_disjoint {ι α : Type*} [DecidableEq ι] [DecidableEq α] {p q : Finset ι}
    {f : ι → Finset α} (hd : ∀ i ∈ p, ∀ j ∈ q, i ≠ j → Disjoint (f i) (f j)) :
    (p ∩ q).biUnion f = p.biUnion f ∩ q.biUnion f := by
  apply Finset.Subset.antisymm
  · intro x hx
    obtain ⟨i, hi, hxi⟩ := Finset.mem_biUnion.mp hx
    exact Finset.mem_inter.mpr ⟨Finset.mem_biUnion.mpr ⟨i, (Finset.mem_inter.mp hi).1, hxi⟩,
      Finset.mem_biUnion.mpr ⟨i, (Finset.mem_inter.mp hi).2, hxi⟩⟩
  · intro x hx
    obtain ⟨h1, h2⟩ := Finset.mem_inter.mp hx
    obtain ⟨i, hi, hxi⟩ := Finset.mem_biUnion.mp h1
    obtain ⟨j, hj, hxj⟩ := Finset.mem_biUnion.mp h2
    have hij : i = j := by
      by_contra hne
      exact Finset.disjoint_left.mp (hd i hi j hj hne) hxi hxj
    subst hij
    exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_inter.mpr ⟨hi, hj⟩, hxj⟩

/-- Nonempty pairwise disjoint blocks are determined by their union. -/
theorem biUnion_inj_of_disjoint {ι α : Type*} [DecidableEq ι] [DecidableEq α] {p q : Finset ι}
    {f : ι → Finset α} (hne : ∀ i ∈ p ∪ q, (f i).Nonempty)
    (hd : ∀ i ∈ p ∪ q, ∀ j ∈ p ∪ q, i ≠ j → Disjoint (f i) (f j))
    (h : p.biUnion f = q.biUnion f) : p = q := by
  apply Finset.Subset.antisymm
  · intro i hi
    obtain ⟨x, hx⟩ := hne i (Finset.mem_union_left _ hi)
    have hxu : x ∈ q.biUnion f := by
      rw [← h]
      exact Finset.mem_biUnion.mpr ⟨i, hi, hx⟩
    obtain ⟨j, hj, hxj⟩ := Finset.mem_biUnion.mp hxu
    have hij : i = j := by
      by_contra hne'
      exact Finset.disjoint_left.mp (hd i (Finset.mem_union_left _ hi) j (Finset.mem_union_right _ hj)
        hne') hx hxj
    exact hij ▸ hj
  · intro j hj
    obtain ⟨x, hx⟩ := hne j (Finset.mem_union_right _ hj)
    have hxu : x ∈ p.biUnion f := by
      rw [h]
      exact Finset.mem_biUnion.mpr ⟨j, hj, hx⟩
    obtain ⟨i, hi, hxi⟩ := Finset.mem_biUnion.mp hxu
    have hij : i = j := by
      by_contra hne'
      exact Finset.disjoint_left.mp (hd i (Finset.mem_union_left _ hi) j (Finset.mem_union_right _ hj)
        hne') hxi hx
    exact hij ▸ hi

/-- A family of block-unions indexed by a union/intersection-closed index family is
union/intersection-closed. -/
theorem UIClosed_biUnion {ι α : Type*} [DecidableEq ι] [DecidableEq α] {P : Finset (Finset ι)}
    {f : ι → Finset α} (hP : UIClosed P)
    (hd : ∀ p ∈ P, ∀ q ∈ P, ∀ i ∈ p, ∀ j ∈ q, i ≠ j → Disjoint (f i) (f j)) :
    UIClosed (P.image fun p => p.biUnion f) := by
  intro X hX Y hY
  obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hX
  obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hY
  constructor
  · exact Finset.mem_image.mpr ⟨p ∪ q, (hP hp hq).1, Finset.union_biUnion⟩
  · exact Finset.mem_image.mpr ⟨p ∩ q, (hP hp hq).2,
      biUnion_inter_of_disjoint fun i hi j hj hij => hd p hp q hq i hi j hj hij⟩

/-! ### The core chain of the `d = 3` cluster -/

/-- The core chain boundaries `0, 11, 18, 20, 21, 22, 26, 33`. -/
def cval : Fin 8 → ℕ := ![0, 11, 18, 20, 21, 22, 26, 33]

/-- The `i`-th core block `[cval i, cval (i+1))`. -/
def coreBlock (i : Fin 7) : Finset ℕ :=
  Finset.Ico (cval (Fin.castSucc i)) (cval (Fin.succ i))

theorem cval_lt (i : Fin 7) : cval (Fin.castSucc i) < cval (Fin.succ i) := by
  fin_cases i <;> decide

theorem Ico_disjoint_of_le (a b c d : ℕ) (h : b ≤ c) : Disjoint (Finset.Ico a b) (Finset.Ico c d) := by
  rw [Finset.disjoint_left]
  intro x hx1 hx2
  obtain ⟨h1, h2⟩ := Finset.mem_Ico.mp hx1
  obtain ⟨h3, h4⟩ := Finset.mem_Ico.mp hx2
  omega

theorem cval_mono (i j : Fin 8) (h : i ≤ j) : cval i ≤ cval j := by
  fin_cases i <;> fin_cases j <;> simp_all <;> decide

theorem coreBlock_nonempty (i : Fin 7) : (coreBlock i).Nonempty := by
  rw [coreBlock]
  exact Finset.nonempty_Ico.mpr (cval_lt i)

theorem coreBlock_disjoint (i j : Fin 7) (hne : i ≠ j) : Disjoint (coreBlock i) (coreBlock j) := by
  have hlt : i < j ∨ j < i := by
    rcases lt_trichotomy i j with h | h | h
    · exact Or.inl h
    · exact absurd h hne
    · exact Or.inr h
  rw [coreBlock, coreBlock]
  rcases hlt with hlt | hlt
  · refine Ico_disjoint_of_le _ _ _ _ ?_
    show cval (Fin.succ i) ≤ cval (Fin.castSucc j)
    refine cval_mono _ _ (Fin.le_def.mpr ?_)
    rw [Fin.val_succ, Fin.val_castSucc]
    have := Fin.lt_def.mp hlt
    omega
  · refine (Ico_disjoint_of_le _ _ _ _ ?_).symm
    show cval (Fin.succ j) ≤ cval (Fin.castSucc i)
    refine cval_mono _ _ (Fin.le_def.mpr ?_)
    rw [Fin.val_succ, Fin.val_castSucc]
    have := Fin.lt_def.mp hlt
    omega

/-- The nine core masks (the eight chain prefixes and one equal-sum alias). -/
def coreMasks : Finset (Finset (Fin 7)) :=
  {(∅ : Finset (Fin 7)), {0}, {0, 1}, {0, 1, 2}, {0, 1, 2, 3}, {0, 1, 2, 4}, {0, 1, 2, 3, 4},
    {0, 1, 2, 3, 4, 5}, {0, 1, 2, 3, 4, 5, 6}}

theorem coreMasks_card : coreMasks.card = 9 := by decide

set_option maxRecDepth 5000 in
theorem UIClosed_coreMasks : UIClosed coreMasks := by
  unfold UIClosed coreMasks
  decide

/-- The core family: block-unions of the core masks. -/
def core : Finset (Finset ℕ) := coreMasks.image fun m => m.biUnion coreBlock

theorem UIClosed_core : UIClosed core :=
  UIClosed_biUnion UIClosed_coreMasks fun _ _ _ _ i _ j _ hij => coreBlock_disjoint i j hij

theorem core_card : core.card = 9 := by
  unfold core
  rw [Finset.card_image_of_injOn, coreMasks_card]
  intro _ _ _ _ h
  exact biUnion_inj_of_disjoint (fun i _ => coreBlock_nonempty i)
    (fun i _ j _ hij => coreBlock_disjoint i j hij) h

/-- Member sizes of a block family are the sums of the block sizes. -/
theorem card_biUnion_coreBlock (m : Finset (Fin 7)) :
    (m.biUnion coreBlock).card = m.sum (fun i => (coreBlock i).card) :=
  Finset.card_biUnion fun i _ j _ hij => coreBlock_disjoint i j hij

/-- Core sizes: every core member has size in the long progression or a short one. -/
theorem core_sizes : ∀ m ∈ coreMasks,
    (m.biUnion coreBlock).card ∈ ({0, 11, 18, 20, 21, 22, 26, 33} : Finset ℕ) := by
  intro m hm
  rw [card_biUnion_coreBlock]
  simp only [coreBlock, Nat.card_Ico]
  have hc : m = (∅ : Finset (Fin 7)) ∨ m = {0} ∨ m = {0, 1} ∨ m = {0, 1, 2} ∨ m = {0, 1, 2, 3} ∨
      m = {0, 1, 2, 4} ∨ m = {0, 1, 2, 3, 4} ∨ m = {0, 1, 2, 3, 4, 5} ∨
      m = {0, 1, 2, 3, 4, 5, 6} := by
    simpa [coreMasks, Finset.mem_insert, Finset.mem_singleton] using hm
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [cval, Fin.castSucc, Fin.succ]

/-! ### The top cube -/

/-- The `a`-th top block `[33 + 11 a, 33 + 11 (a+1))`. -/
def topBlock (a : ℕ) : Finset ℕ := Finset.Ico (33 + 11 * a) (33 + 11 * (a + 1))

theorem topBlock_card (a : ℕ) : (topBlock a).card = 11 := by
  rw [topBlock, Nat.card_Ico]
  omega

theorem topBlock_nonempty (a : ℕ) : (topBlock a).Nonempty := by
  rw [topBlock]
  exact Finset.nonempty_Ico.mpr (by omega)

theorem topBlock_disjoint (a b : ℕ) (h : a ≠ b) : Disjoint (topBlock a) (topBlock b) := by
  rw [topBlock, topBlock]
  rcases lt_trichotomy a b with hlt | hlt | hlt
  · exact Ico_disjoint_of_le _ _ _ _ (by omega)
  · exact absurd hlt h
  · exact (Ico_disjoint_of_le _ _ _ _ (by omega)).symm

/-- The top cube: block-unions of subsets of `range (L − 1)`. -/
def top (L : ℕ) : Finset (Finset ℕ) :=
  (Finset.range (L - 1)).powerset.image fun S => S.biUnion topBlock

theorem UIClosed_top (L : ℕ) : UIClosed (top L) :=
  UIClosed_biUnion (uiClosed_powerset _) fun _ _ _ _ i _ j _ hij =>
    topBlock_disjoint i j hij

theorem top_card (L : ℕ) : (top L).card = 2 ^ (L - 1) := by
  unfold top
  rw [Finset.card_image_of_injOn, Finset.card_powerset, Finset.card_range]
  intro _ _ _ _ h
  exact biUnion_inj_of_disjoint (fun i _ => topBlock_nonempty i)
    (fun i _ j _ hij => topBlock_disjoint i j hij) h

theorem top_sizes {L : ℕ} {X : Finset ℕ} (hX : X ∈ top L) : ∃ k ≤ L - 1, X.card = 11 * k := by
  obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hX
  refine ⟨S.card, ?_, ?_⟩
  · have hsub := Finset.mem_powerset.mp hS
    calc S.card ≤ (Finset.range (L - 1)).card := Finset.card_le_card hsub
      _ = L - 1 := Finset.card_range _
  · rw [Finset.card_biUnion fun i _ j _ hij => topBlock_disjoint i j hij]
    simp only [topBlock_card]
    rw [Finset.sum_const_nat (fun _ _ => rfl), Nat.mul_comm]

/-! ### The cluster size set and the doubling bound -/

/-- The isolated `d = 3` cluster (K1 parity) of length `L`. -/
def td3 (L : ℕ) : Finset ℕ :=
  (Finset.range (L + 3)).image (fun j => 11 * j) ∪
    ({18, 20, 21, 26} : Finset ℕ).biUnion fun off =>
      (Finset.range L).image fun j => off + 11 * j

theorem mem_td3_long {L j k : ℕ} (hj : j ≤ 3) (hk : k ≤ L - 1) (hL : 1 ≤ L) :
    11 * j + 11 * k ∈ td3 L := by
  unfold td3
  refine Finset.mem_union_left _ (Finset.mem_image.mpr ⟨j + k, Finset.mem_range.mpr ?_, ?_⟩)
  · show j + k < L + 3
    omega
  · ring

theorem mem_td3_short {L k : ℕ} {off : ℕ} (hoff : off ∈ ({18, 20, 21, 26} : Finset ℕ))
    (hk : k ≤ L - 1) (hL : 1 ≤ L) : off + 11 * k ∈ td3 L := by
  unfold td3
  refine Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨off, hoff, ?_⟩)
  exact Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (by omega), rfl⟩

/-- **The `×2` doubling bound: `9 · 2 ^ (L − 1) ≤ H (td3 L)` for every `L ≥ 2`.** -/
theorem x2_doubling_thm (L : ℕ) (hL : 2 ≤ L) : 9 * 2 ^ (L - 1) ≤ H (td3 L) := by
  have hmem : ∀ X ∈ prod2 core (top L), X.card ∈ td3 L := by
    intro X hX
    obtain ⟨A, hA, B, hB, hcard⟩ := card_mem_prod2 hX
    obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp hA
    obtain ⟨k, hk, hBcard⟩ := top_sizes hB
    rw [hcard, hBcard]
    have hcore := core_sizes m hm
    have hcases : (m.biUnion coreBlock).card = 0 ∨ (m.biUnion coreBlock).card = 11 ∨
        (m.biUnion coreBlock).card = 18 ∨ (m.biUnion coreBlock).card = 20 ∨
        (m.biUnion coreBlock).card = 21 ∨ (m.biUnion coreBlock).card = 22 ∨
        (m.biUnion coreBlock).card = 26 ∨ (m.biUnion coreBlock).card = 33 := by
      simpa [Finset.mem_insert, Finset.mem_singleton] using hcore
    rcases hcases with h | h | h | h | h | h | h | h
    · rw [h]; exact mem_td3_long (j := 0) (by omega) hk (by omega)
    · rw [h]; exact mem_td3_long (j := 1) (by omega) hk (by omega)
    · rw [h]; exact mem_td3_short (by decide) hk (by omega)
    · rw [h]; exact mem_td3_short (by decide) hk (by omega)
    · rw [h]; exact mem_td3_short (by decide) hk (by omega)
    · rw [h]; exact mem_td3_long (j := 2) (by omega) hk (by omega)
    · rw [h]; exact mem_td3_short (by decide) hk (by omega)
    · rw [h]; exact mem_td3_long (j := 3) (by omega) hk (by omega)
  have hcard2 : (prod2 core (top L)).card = 9 * 2 ^ (L - 1) := by
    rw [card_prod2, core_card, top_card]
  rw [← hcard2]
  exact H_ge_general (UIClosed_prod2 UIClosed_core (UIClosed_top L)) hmem

/-- The doubling bound at `L = 2`: `H (td3 2) ≥ 18`. -/
theorem x2_L2 : 18 ≤ H (td3 2) := by
  simpa using x2_doubling_thm 2 (by omega)

/-- The doubling bound at `L = 6`: `H (td3 6) ≥ 288`. -/
theorem x2_L6 : 288 ≤ H (td3 6) := by
  simpa [Nat.pow_succ, Nat.pow_zero] using x2_doubling_thm 6 (by omega)

end Erdos1183
