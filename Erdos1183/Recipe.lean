module

public import Mathlib

public import Erdos1183.Basic

public import Erdos1183.CertCore

/-!
# Recipes: explicit union/intersection-closed families for a rank mask

A *rank mask* `z : ℕ` is a set of ranks stored bit by bit (bit `i` is set iff rank `i` is in the
set).  A **recipe** (`Erdos1183.CertCore`) builds a union/intersection-closed family of finite
sets of naturals whose member cardinalities all lie in the mask:

* `chain`: the chain `[0, r)` through the ranks `r` of the mask;
* `join j l r`: the family of `l` on the ranks `≤ j`, and above it the family of `r` on the ranks
  `≥ j` (shifted down by `j`), glued on top of the common prefix `[0, j)`;
* `double d b`: the family of `b` on the ranks `t` with `t + d` also a rank, and the same members
  with a fresh block of `d` points adjoined.

These are the three constructions of Ali Uyar's rank-word framework for Erdős #1183.  Everything in
this file is proved from the definition of `UIClosed`; nothing is assumed.

The three constructions are the only lower-bound ingredients of the certificate tree of
`Erdos1183/Cert.lean`.  The function `sizeN` is the `Nat`-valued size shadow of `build` used by
the kernel-checked certificate test `CertCore.ok`, while `neOf` (`Bool`) and `topOf` (`ℕ`) are
auxiliary shadows used internally by `recipe_spec` to tie `sizeN` to the explicit family.
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

/-! ### Rank masks -/

/-- The ranks of the mask `z`.  Only the 64 lowest bits are ever read: every mask of a prefix of
word length below 64 is below `2 ^ 64`, and the certificate tree is checked to be that shallow. -/
def bits (z : ℕ) : Finset ℕ := (Finset.range 64).filter (fun i => z.testBit i)

theorem mem_bits {z i : ℕ} : i ∈ bits z ↔ (i < 64 ∧ z.testBit i = true) := by
  simp [bits]

theorem bitOf_eq (z i : ℕ) : (z.testBit i).toNat = bitOf z i := by
  have h1 : z.testBit i = (z >>> i).testBit 0 := by rw [Nat.testBit_shiftRight]; simp
  rw [h1, Nat.testBit_zero]
  unfold bitOf
  by_cases h : (z >>> i) % 2 = 1
  · rw [h]
    rfl
  · rw [show (z >>> i) % 2 = 0 by omega]
    rfl

theorem bits_card (z : ℕ) : (bits z).card = popc z := by
  rw [bits, Finset.card_filter]
  have hcongr : (∑ x ∈ Finset.range 64, if z.testBit x then 1 else 0) =
      ∑ x ∈ Finset.range 64, bitOf z x := by
    refine Finset.sum_congr rfl fun x _ => ?_
    have hb := bitOf_eq z x
    by_cases h : z.testBit x = true
    · rw [h, Bool.toNat_true] at hb
      rw [hb]
      simp [h]
    · have h' : z.testBit x = false := by
        cases h2 : z.testBit x <;> simp_all
      rw [h', Bool.toNat_false] at hb
      rw [hb]
      simp [h']
  rw [hcongr]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.zero_add]
  rfl

theorem range_injective : Function.Injective (Finset.range) := by
  intro a b h
  have := congrArg Finset.card h
  simpa using this

theorem log2_lt_of_lt {z : ℕ} (hz : z < 2 ^ 64) : z.log2 < 64 := by
  by_contra hn
  have h3 : 64 ≤ z.log2 := by omega
  by_cases hz0 : z = 0
  · simp [hz0] at h3
  · have : 2 ^ 64 ≤ z := (Nat.le_log2 hz0).mp h3
    omega

theorem testBit_lt_of_lt {z k : ℕ} (hz : z < 2 ^ 64) (h : z.testBit k = true) : k < 64 := by
  have h1 := Nat.ge_two_pow_of_testBit h
  have h2 : 2 ^ k < 2 ^ 64 := lt_of_le_of_lt h1 hz
  by_contra hnk
  have h4 : 64 ≤ k := by omega
  have : 2 ^ 64 ≤ 2 ^ k := (Nat.pow_le_pow_iff_right (by omega)).mpr h4
  omega

theorem bits_and_low {z j i : ℕ} (_hz : z < 2 ^ 64) :
    i ∈ bits (z &&& (2 ^ (j + 1) - 1)) ↔ (i ∈ bits z ∧ i ≤ j) := by
  simp only [mem_bits, Nat.testBit_and, Nat.testBit_two_pow_sub_one, Bool.and_eq_true,
    decide_eq_true_eq]
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨⟨h1, h2⟩, by omega⟩
  · rintro ⟨⟨h1, h2⟩, h4⟩
    exact ⟨h1, h2, by omega⟩

theorem bits_shiftRight {z j i : ℕ} (hz : z < 2 ^ 64) :
    i ∈ bits (z >>> j) ↔ (j + i ∈ bits z) := by
  simp only [mem_bits, Nat.testBit_shiftRight]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨testBit_lt_of_lt hz h2, h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨by omega, h2⟩

theorem bits_and_shift {z d i : ℕ} (hz : z < 2 ^ 64) :
    i ∈ bits (z &&& (z >>> d)) ↔ (i ∈ bits z ∧ d + i ∈ bits z) := by
  simp only [mem_bits, Nat.testBit_and, Nat.testBit_shiftRight, Bool.and_eq_true]
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨⟨h1, h2⟩, testBit_lt_of_lt hz h3, h3⟩
  · rintro ⟨⟨h1, h2⟩, h4, h5⟩
    exact ⟨h1, h2, h5⟩

theorem and_shiftZero (z : ℕ) : z &&& (z >>> 0) = z := by
  refine Nat.eq_of_testBit_eq fun i => ?_
  rw [Nat.testBit_and, Nat.testBit_shiftRight, Nat.zero_add]
  simp

/-! ### The size shadow, nonemptiness and the top -/

/-- Is the family nonempty. -/
def neOf : Recipe → ℕ → Bool
  | .chain, z => decide (0 < z)
  | .join j l r, z => neOf l (z &&& lowMask j) || neOf r (z >>> j)
  | .double d b, z => neOf b (z &&& (z >>> d))

/-- The size of the greatest member (0 when the family is empty). -/
def topOf : Recipe → ℕ → ℕ
  | .chain, z => z.log2
  | .join j l r, z => if neOf r (z >>> j) then j + topOf r (z >>> j) else topOf l (z &&& lowMask j)
  | .double d b, z => topOf b (z &&& (z >>> d)) + d

/-- The explicit family: a `Finset` of finite sets of naturals. -/
def build : Recipe → ℕ → Finset (Finset ℕ)
  | .chain, z => (bits z).image Finset.range
  | .join j l r, z =>
      build l (z &&& lowMask j) ∪
        (build r (z >>> j)).image (fun b => Finset.range j ∪ b.image (fun x => x + j))
  | .double d b, z =>
      build b (z &&& (z >>> d)) ∪
        (build b (z &&& (z >>> d))).image
          (fun a => a ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d))

/-! ### Generic closure lemmas -/

/-- The union of two union/intersection-closed families in which every member of the first is
below every member of the second is union/intersection-closed. -/
theorem UIClosed_union_of_le {α : Type*} [DecidableEq α] {A C : Finset (Finset α)}
    (hA : UIClosed A) (hC : UIClosed C) (hle : ∀ X ∈ A, ∀ Y ∈ C, X ⊆ Y) :
    UIClosed (A ∪ C) := by
  intro X hX Y hY
  rcases Finset.mem_union.mp hX with hX | hX <;> rcases Finset.mem_union.mp hY with hY | hY
  · exact ⟨Finset.mem_union_left _ (hA hX hY).1, Finset.mem_union_left _ (hA hX hY).2⟩
  · constructor
    · rw [Finset.union_eq_right.mpr (hle X hX Y hY)]
      exact Finset.mem_union_right _ hY
    · rw [Finset.inter_eq_left.mpr (hle X hX Y hY)]
      exact Finset.mem_union_left _ hX
  · constructor
    · rw [Finset.union_eq_left.mpr (hle Y hY X hX)]
      exact Finset.mem_union_right _ hX
    · rw [Finset.inter_eq_right.mpr (hle Y hY X hX)]
      exact Finset.mem_union_left _ hY
  · exact ⟨Finset.mem_union_right _ (hC hX hY).1, Finset.mem_union_right _ (hC hX hY).2⟩

/-- Gluing a fixed set below a shifted family: `{R ∪ (b + j) | b ∈ B}` is union/intersection-closed
when `B` is. -/
theorem UIClosed_image_top (B : Finset (Finset ℕ)) (R : Finset ℕ) (j : ℕ) (hB : UIClosed B) :
    UIClosed (B.image (fun b => R ∪ b.image (fun x => x + j))) := by
  intro X hX Y hY
  obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hX
  obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp hY
  have hshift : ∀ s t : Finset ℕ,
      (s ∩ t).image (fun x => x + j) = (s.image (fun x => x + j)) ∩ (t.image (fun x => x + j)) := by
    intro s t
    exact Finset.image_inter _ _ (fun x y h => Nat.add_right_cancel h)
  constructor
  · refine Finset.mem_image.mpr ⟨b ∪ c, (hB hb hc).1, ?_⟩
    rw [Finset.image_union]
    ext x
    simp only [Finset.mem_union]
    tauto
  · refine Finset.mem_image.mpr ⟨b ∩ c, (hB hb hc).2, ?_⟩
    rw [hshift]
    ext x
    simp only [Finset.mem_union, Finset.mem_inter]
    tauto

/-- Doubling a family by a block disjoint from all its members. -/
theorem UIClosed_union_block {F : Finset (Finset ℕ)} {β : Finset ℕ}
    (hdisj : ∀ a ∈ F, Disjoint a β) (hF : UIClosed F) :
    UIClosed (F ∪ F.image (fun a => a ∪ β)) := by
  have hnb : ∀ a ∈ F, ∀ x : ℕ, x ∈ a → x ∉ β := fun a ha x hx =>
    Finset.disjoint_left.mp (hdisj a ha) hx
  -- the three set identities behind the closure proof
  have hid1 : ∀ a a' : Finset ℕ, (a ∪ β) ∪ a' = (a ∪ a') ∪ β := by
    intro a a'
    ext x
    simp only [Finset.mem_union]
    tauto
  have hid2 : ∀ a ∈ F, ∀ a' ∈ F, (a ∪ β) ∩ a' = a ∩ a' := by
    intro a ha a' ha'
    ext x
    simp only [Finset.mem_inter, Finset.mem_union]
    have hx' : x ∈ a' → x ∉ β := hnb a' ha' x
    tauto
  have hid3 : ∀ a ∈ F, ∀ a' ∈ F, (a ∪ β) ∩ (a' ∪ β) = (a ∩ a') ∪ β := by
    intro a ha a' ha'
    ext x
    simp only [Finset.mem_inter, Finset.mem_union]
    have hxa : x ∈ a → x ∉ β := hnb a ha x
    have hxa' : x ∈ a' → x ∉ β := hnb a' ha' x
    tauto
  intro X hX Y hY
  rcases Finset.mem_union.mp hX with hX | hX <;> rcases Finset.mem_union.mp hY with hY | hY
  · exact ⟨Finset.mem_union_left _ (hF hX hY).1, Finset.mem_union_left _ (hF hX hY).2⟩
  · obtain ⟨a', ha', rfl⟩ := Finset.mem_image.mp hY
    constructor
    · refine Finset.mem_union_right _ (Finset.mem_image.mpr ⟨X ∪ a', (hF hX ha').1, ?_⟩)
      ext x
      simp only [Finset.mem_union]
      tauto
    · rw [Finset.inter_comm, hid2 a' ha' X hX, Finset.inter_comm]
      exact Finset.mem_union_left _ (hF hX ha').2
  · obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hX
    constructor
    · refine Finset.mem_union_right _ (Finset.mem_image.mpr ⟨a ∪ Y, (hF ha hY).1, (hid1 a Y).symm⟩)
    · rw [hid2 a ha Y hY]
      exact Finset.mem_union_left _ (hF ha hY).2
  · obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hX
    obtain ⟨a', ha', rfl⟩ := Finset.mem_image.mp hY
    constructor
    · refine Finset.mem_union_right _ (Finset.mem_image.mpr ⟨a ∪ a', (hF ha ha').1, ?_⟩)
      ext x
      simp only [Finset.mem_union]
      tauto
    · rw [hid3 a ha a' ha']
      exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨a ∩ a', (hF ha ha').2, rfl⟩)

/-! ### The specification of the three constructions -/

set_option maxHeartbeats 1200000 in
/-- **Every recipe builds a union/intersection-closed family with member cardinalities in the
mask, lying below its greatest member, and with at least `sizeN` members.** -/
theorem recipe_spec : ∀ (r : Recipe) (z : ℕ), z < 2 ^ 64 →
    UIClosed (build r z) ∧
    (∀ X ∈ build r z, X.card ∈ bits z) ∧
    ((build r z).Nonempty ↔ neOf r z = true) ∧
    (∀ X ∈ build r z, X ⊆ Finset.range (topOf r z)) ∧
    (neOf r z = true → topOf r z ∈ bits z) ∧
    sizeN r z ≤ (build r z).card := by
  intro r
  induction r with
  | chain =>
    intro z hz
    simp only [build, sizeN, neOf, topOf]
    have hlog : z.log2 ∈ bits z ↔ 0 < z := by
      rw [mem_bits]
      constructor
      · rintro ⟨-, h⟩
        by_contra h0
        rw [show z = 0 by omega] at h
        simp at h
      · intro h
        exact ⟨log2_lt_of_lt hz, Nat.testBit_log2 (by omega)⟩
    have hne : ((bits z).image Finset.range).Nonempty ↔ decide (0 < z) = true := by
      rw [decide_eq_true_eq]
      constructor
      · rintro ⟨X, hX⟩
        obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hX
        rw [mem_bits] at ha
        by_contra h0
        rw [show z = 0 by omega] at ha
        simp at ha
      · intro h
        exact ⟨Finset.range z.log2, Finset.mem_image.mpr ⟨z.log2, hlog.mpr h, rfl⟩⟩
    have htop : decide (0 < z) = true → z.log2 ∈ bits z := by
      intro h
      rw [decide_eq_true_eq] at h
      exact hlog.mpr h
    refine ⟨?_, ?_, hne, ?_, htop, ?_⟩
    · intro X hX Y hY
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hX
      obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hY
      constructor
      · refine Finset.mem_image.mpr ⟨max a b, ?_, (Finset.range_union_range a b).symm⟩
        rcases le_total a b with h | h
        · rw [max_eq_right h]; exact hb
        · rw [max_eq_left h]; exact ha
      · refine Finset.mem_image.mpr ⟨min a b, ?_, (Finset.range_inter_range a b).symm⟩
        rcases le_total a b with h | h
        · rw [min_eq_left h]; exact ha
        · rw [min_eq_right h]; exact hb
    · intro X hX
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hX
      rw [Finset.card_range]
      exact ha
    · intro X hX
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hX
      rw [mem_bits] at ha
      refine Finset.range_subset_range.mpr ?_
      by_cases hz0 : z = 0
      · rw [hz0] at ha
        simp at ha
      · exact (Nat.le_log2 hz0).mpr (Nat.ge_two_pow_of_testBit ha.2)
    · rw [Finset.card_image_of_injective _ range_injective, bits_card]
  | join j l r ihl ihr =>
    intro z hz
    have hzl : z &&& lowMask j < 2 ^ 64 := by
      have : z &&& lowMask j ≤ z := Nat.and_le_left
      omega
    have hzr : z >>> j < 2 ^ 64 := by
      have : z >>> j ≤ z := by
        rw [Nat.shiftRight_eq_div_pow]
        exact Nat.div_le_self z (2 ^ j)
      omega
    obtain ⟨Hl1, Hl2, Hl3, Hl4, Hl5, Hl6⟩ := ihl _ hzl
    obtain ⟨Hr1, Hr2, Hr3, Hr4, Hr5, Hr6⟩ := ihr _ hzr
    simp only [build, sizeN, neOf, topOf]
    -- every member of the left family lies in `range j`
    have hsub : ∀ X ∈ build l (z &&& lowMask j), X ⊆ Finset.range j := by
      intro X hX
      by_cases hA : (build l (z &&& lowMask j)).Nonempty
      · have ht := Hl5 (Hl3.mp hA)
        have hj : topOf l (z &&& lowMask j) ≤ j := (bits_and_low hz).mp ht |>.2
        exact (Hl4 X hX).trans (Finset.range_subset_range.mpr hj)
      · exact absurd ⟨X, hX⟩ hA
    have hphi : ∀ b ∈ build r (z >>> j),
        (Finset.range j ∪ b.image (fun x => x + j)).card = j + b.card := by
      intro b hb
      rw [Finset.card_union_of_disjoint]
      · rw [Finset.card_range, Finset.card_image_of_injective _ (fun x y h => Nat.add_right_cancel h)]
      · rw [Finset.disjoint_left]
        rintro x hx h3
        obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp h3
        simp only [Finset.mem_range] at hx
        omega
    have hphi_mem : ∀ b ∈ build r (z >>> j), j + b.card ∈ bits z := fun b hb =>
      (bits_shiftRight hz).mp (Hr2 b hb)
    have hphi_inj : ∀ b ∈ build r (z >>> j), ∀ c ∈ build r (z >>> j),
        (Finset.range j ∪ b.image (fun x => x + j)) = (Finset.range j ∪ c.image (fun x => x + j)) →
        b = c := by
      intro b hb c hc h
      apply Finset.Subset.antisymm
      · intro x hx
        have h1 : x + j ∈ Finset.range j ∪ c.image (fun y => y + j) := by
          rw [← h]
          exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨x, hx, rfl⟩)
        rcases Finset.mem_union.mp h1 with h2 | h2
        · simp only [Finset.mem_range] at h2
          omega
        · obtain ⟨y, hy, hyx⟩ := Finset.mem_image.mp h2
          exact (Nat.add_right_cancel hyx) ▸ hy
      · intro x hx
        have h1 : x + j ∈ Finset.range j ∪ b.image (fun y => y + j) := by
          rw [h]
          exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨x, hx, rfl⟩)
        rcases Finset.mem_union.mp h1 with h2 | h2
        · simp only [Finset.mem_range] at h2
          omega
        · obtain ⟨y, hy, hyx⟩ := Finset.mem_image.mp h2
          exact (Nat.add_right_cancel hyx) ▸ hy
    have hcardR : ((build r (z >>> j)).image
        (fun b => Finset.range j ∪ b.image (fun x => x + j))).card = (build r (z >>> j)).card := by
      rw [Finset.card_image_of_injOn]
      exact fun b hb c hc h => hphi_inj b hb c hc h
    have hinter : (build l (z &&& lowMask j) ∩ (build r (z >>> j)).image
        (fun b => Finset.range j ∪ b.image (fun x => x + j))) ⊆ {Finset.range j} := by
      intro X hX
      rw [Finset.mem_inter] at hX
      obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hX.2
      simp only [Finset.mem_singleton]
      exact Finset.Subset.antisymm (hsub _ hX.1) (fun x hx => Finset.mem_union_left _ hx)
    have hne : (build l (z &&& lowMask j) ∪ (build r (z >>> j)).image
        (fun b => Finset.range j ∪ b.image (fun x => x + j))).Nonempty ↔
        (neOf l (z &&& lowMask j) || neOf r (z >>> j)) = true := by
      simp only [Finset.union_nonempty, Hl3, Hr3, Finset.image_nonempty]
      cases hl : neOf l (z &&& lowMask j) <;> cases hr : neOf r (z >>> j) <;> simp
    refine ⟨?_, ?_, hne, ?_, ?_, ?_⟩
    · exact UIClosed_union_of_le Hl1 (UIClosed_image_top _ _ _ Hr1)
        (fun X hX Y hY => by
          obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hY
          exact (hsub X hX).trans (fun x hx => Finset.mem_union_left _ hx))
    · intro X hX
      rcases Finset.mem_union.mp hX with hX | hX
      · exact (bits_and_low hz).mp (Hl2 X hX) |>.1
      · obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hX
        rw [hphi b hb]
        exact hphi_mem b hb
    · intro X hX
      by_cases hneR : neOf r (z >>> j) = true
      · rw [ite_eq_left hneR]
        have hb : X ⊆ Finset.range j ∪ Finset.range (j + topOf r (z >>> j)) := by
          rcases Finset.mem_union.mp hX with hX | hX
          · exact (hsub X hX).trans (fun x hx => Finset.mem_union_left _ hx)
          · obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hX
            intro x hx
            rcases Finset.mem_union.mp hx with h2 | h2
            · exact Finset.mem_union_left _ h2
            · obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp h2
              refine Finset.mem_union_right _ (Finset.mem_range.mpr ?_)
              have := Finset.mem_range.mp (Hr4 b hb hy)
              omega
        refine hb.trans ?_
        rw [Finset.range_union_range, max_eq_right (Nat.le_add_right j _)]
      · rw [ite_eq_right hneR]
        have hB : build r (z >>> j) = ∅ := by
          by_contra h
          exact hneR (Hr3.mp (Finset.ne_empty_iff_nonempty.mp h))
        rw [hB] at hX
        simp only [Finset.image_empty, Finset.union_empty] at hX
        exact Hl4 X hX
    · intro h
      by_cases hneR : neOf r (z >>> j) = true
      · rw [ite_eq_left hneR]
        exact (bits_shiftRight hz).mp (Hr5 hneR)
      · rw [ite_eq_right hneR]
        have hneL : neOf l (z &&& lowMask j) = true := by
          rw [Bool.or_eq_true] at h
          rcases h with h | h
          · exact h
          · exact absurd h hneR
        exact (bits_and_low hz).mp (Hl5 hneL) |>.1
    · have h1 := Finset.card_union_add_card_inter (build l (z &&& lowMask j))
        ((build r (z >>> j)).image (fun b => Finset.range j ∪ b.image (fun x => x + j)))
      rw [hcardR] at h1
      have h2 : (build l (z &&& lowMask j) ∩ (build r (z >>> j)).image
          (fun b => Finset.range j ∪ b.image (fun x => x + j))).card ≤ 1 := by
        have := Finset.card_le_card hinter
        simpa using this
      have h3 : (build l (z &&& lowMask j) ∩ (build r (z >>> j)).image
          (fun b => Finset.range j ∪ b.image (fun x => x + j))).card ≤ ((build r (z >>> j)).image
          (fun b => Finset.range j ∪ b.image (fun x => x + j))).card :=
        Finset.card_le_card Finset.inter_subset_right
      omega
  | double d b ihb =>
    intro z hz
    have hz' : z &&& (z >>> d) < 2 ^ 64 := Nat.lt_of_le_of_lt Nat.and_le_left hz
    obtain ⟨H1, H2, H3, H4, H5, H6⟩ := ihb _ hz'
    simp only [build, sizeN, neOf, topOf]
    by_cases hd : d = 0
    · subst hd
      have hβ0 : Finset.Ico (topOf b (z &&& (z >>> 0))) (topOf b (z &&& (z >>> 0)) + 0) = ∅ := by
        rw [Nat.add_zero]
        exact Finset.Ico_self _
      have hE : (build b (z &&& (z >>> 0))).image
          (fun a => a ∪ Finset.Ico (topOf b (z &&& (z >>> 0))) (topOf b (z &&& (z >>> 0)) + 0)) =
          build b (z &&& (z >>> 0)) := by
        rw [hβ0]
        ext X
        simp
      have hz0 : z &&& (z >>> 0) = z := and_shiftZero z
      rw [hz0] at H1 H2 H3 H4 H5 H6
      rw [hE, Finset.union_self, Nat.add_zero, ite_eq_left rfl, hz0]
      exact ⟨H1, H2, H3, H4, H5, H6⟩
    · have hsub : ∀ a ∈ build b (z &&& (z >>> d)),
          a ⊆ Finset.range (topOf b (z &&& (z >>> d))) := H4
      have hdisj : ∀ a ∈ build b (z &&& (z >>> d)),
          Disjoint a (Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d)) := by
        intro a ha
        rw [Finset.disjoint_left]
        intro x hx hx'
        have h1 := Finset.mem_range.mp (hsub a ha hx)
        have h2 := Finset.mem_Ico.mp hx'
        omega
      have hcard : ∀ a ∈ build b (z &&& (z >>> d)),
          (a ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d)).card =
            a.card + d := by
        intro a ha
        rw [Finset.card_union_of_disjoint (hdisj a ha), Nat.card_Ico]
        omega
      have hmem : ∀ a ∈ build b (z &&& (z >>> d)),
          (a ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d)).card ∈ bits z := by
        intro a ha
        rw [hcard a ha]
        have h := (bits_and_shift hz).mp (H2 a ha) |>.2
        rw [Nat.add_comm] at h
        exact h
      have hinj : ∀ a ∈ build b (z &&& (z >>> d)), ∀ a' ∈ build b (z &&& (z >>> d)),
          a ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d) =
            a' ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d) → a = a' := by
        intro a ha a' ha' h
        apply Finset.Subset.antisymm
        · intro x hx
          have h1 : x ∈ a' ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d) := by
            rw [← h]
            exact Finset.mem_union_left _ hx
          rcases Finset.mem_union.mp h1 with h2 | h2
          · exact h2
          · exact absurd (Finset.disjoint_left.mp (hdisj a ha) hx h2) (by simp)
        · intro x hx
          have h1 : x ∈ a ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d) := by
            rw [h]
            exact Finset.mem_union_left _ hx
          rcases Finset.mem_union.mp h1 with h2 | h2
          · exact h2
          · exact absurd (Finset.disjoint_left.mp (hdisj a' ha') hx h2) (by simp)
      have hcardI : ((build b (z &&& (z >>> d))).image
          (fun a => a ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d))).card =
          (build b (z &&& (z >>> d))).card := by
        rw [Finset.card_image_of_injOn]
        exact fun a ha a' ha' h => hinj a ha a' ha' h
      have hdisj' : Disjoint (build b (z &&& (z >>> d)))
          ((build b (z &&& (z >>> d))).image
            (fun a => a ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d))) := by
        rw [Finset.disjoint_left]
        rintro X hX h3
        obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp h3
        have h1 : topOf b (z &&& (z >>> d)) ∈
            Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d) :=
          Finset.mem_Ico.mpr ⟨Nat.le_refl _, by omega⟩
        have h2 := Finset.mem_range.mp (hsub _ hX (Finset.mem_union_right _ h1))
        omega
      have hrange : ∀ a ∈ build b (z &&& (z >>> d)),
          a ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d) ⊆
            Finset.range (topOf b (z &&& (z >>> d)) + d) := by
        intro a ha
        have h1 : Finset.range (topOf b (z &&& (z >>> d))) ∪
            Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d) =
            Finset.range (topOf b (z &&& (z >>> d)) + d) := by
          rw [Finset.range_eq_Ico, Finset.Ico_union_Ico' (Nat.le_refl _) (Nat.zero_le _),
            Nat.zero_min, Nat.max_eq_right (Nat.le_add_right _ d)]
          exact (Finset.range_eq_Ico _).symm
        rw [← h1]
        exact Finset.union_subset_union (hsub a ha) (Finset.Subset.rfl)
      have hne : (build b (z &&& (z >>> d)) ∪ (build b (z &&& (z >>> d))).image
          (fun a => a ∪ Finset.Ico (topOf b (z &&& (z >>> d))) (topOf b (z &&& (z >>> d)) + d))).Nonempty ↔
          neOf b (z &&& (z >>> d)) = true := by
        simp only [Finset.union_nonempty, H3, Finset.image_nonempty]
        cases hb : neOf b (z &&& (z >>> d)) <;> simp
      rw [ite_eq_right hd]
      refine ⟨UIClosed_union_block hdisj H1, ?_, hne, ?_, ?_, ?_⟩
      · intro X hX
        rcases Finset.mem_union.mp hX with hX | hX
        · exact (bits_and_shift hz).mp (H2 X hX) |>.1
        · obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hX
          exact hmem a ha
      · intro X hX
        rcases Finset.mem_union.mp hX with hX | hX
        · exact (hsub X hX).trans (Finset.range_subset_range.mpr (Nat.le_add_right _ d))
        · obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hX
          exact hrange a ha
      · intro h
        have h2 := (bits_and_shift hz).mp (H5 h) |>.2
        rw [Nat.add_comm] at h2
        exact h2
      · rw [Finset.card_union_of_disjoint hdisj', hcardI]
        omega
end Erdos1183
