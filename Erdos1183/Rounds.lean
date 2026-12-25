module

public import Mathlib

public import Erdos1183.Cert

public import Erdos1183.Ramsey

/-!
# The transfer: from a passing certificate tree to a lower bound for `f`

A certificate tree (`Erdos1183/Cert.lean`) speaks about *rank colourings*: every binary word has a
prefix whose two colour classes carry certified families.  An arbitrary colouring `c` of the
finite subsets of a ground set need not be a rank colouring, but Ramsey's theorem
(`Erdos1183/Ramsey.lean`) produces large point sets on which the colouring depends only on the
size.

**The rounds.**  Fix a certificate tree `tree` of depth `K`, a pool bound `N` with `need K K ≤ N`,
a base set `A` and a pool `Q` disjoint from it.  While the pool has at least `N` points: select
`K` points `S ⊆ Q` on which `Z ↦ c (A ∪ Z)` depends only on `|Z|`; read the rank word
`w i = c (A ∪ {first i points})`; let the tree find a good prefix of length `ℓ ≤ K + 1`; build the
two recipe families of that prefix on the first `ℓ - 1` points of `S` and glue them on top of `A`;
continue with the base `A ∪ {first ℓ - 1 points}` and the pool minus those points.  `Run` is the
result of such a run.

**The count.**  A round contributes the certified paired size `v₀ + v₁`, `500 (v₀ + v₁) ≥ 611 ℓ`.
Merging the families of a round with the later ones loses at most **one member in total over both
colours**: a member of both is squeezed between the new base `A'` (every earlier member lies in
`A'`, every later member contains `A'`), so the only possible common member is `A'` itself; and
`A'` uses all `ℓ - 1` points, so its size is a rank of the colour of the last letter `w (ℓ - 1)`,
which excludes one of the two colours.  Since a round consumes `ℓ - 1` points and gains
`611 ℓ - 500 ≥ 611 (ℓ - 1)`, the paired size is at least `611 / 500` per consumed point:
`611 * U.card ≤ 500 * (G0.card + G1.card)`.

**The lower bound** (`Erdos1183/LowerBound.lean`).  With `A = ∅` and `Q = univ : Finset (Fin n)`
the run stops with `n < N + U.card`, one family has at least `611 * U.card / 1000` members and is
a monochromatic union/intersection-closed family of subsets of `Fin n`; hence
`611 * (n + 1 - N) ≤ 1000 * f n` with `N = need K K`.  The additive constant is explicit but
enormous (a tower of Ramsey numbers); the point is the slope `611 / 1000 > 53 / 88`.
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

section Transfer

variable {α : Type} [DecidableEq α]

/-! ### Three elementary helpers -/

omit [DecidableEq α] in
/-- **Enumeration.**  A set of `K > 0` points is the image of the first `K` naturals under a
function that is injective there. -/
theorem exists_enumeration (S : Finset α) (K : ℕ) (hS : S.card = K) (hK : 0 < K) :
    ∃ e : ℕ → α, (∀ j, j < K → e j ∈ S) ∧ (∀ i, i < K → ∀ j, j < K → e i = e j → i = j) ∧
      ∀ x ∈ S, ∃ k, k < K ∧ e k = x := by
  have hcard : Fintype.card ↥S = K := by simp [hS]
  let iso : ↥S ≃ Fin K := (Fintype.equivFin ↥S).trans (finCongr hcard)
  refine ⟨fun j => if h : j < K then ((iso.symm ⟨j, h⟩ : ↥S) : α) else ((iso.symm ⟨0, hK⟩ : ↥S) : α),
    ?_, ?_, ?_⟩
  · intro j hj
    simp only [dite_eq_left hj]
    exact (iso.symm ⟨j, hj⟩).2
  · intro i hi j hj h
    simp only [dite_eq_left hi, dite_eq_left hj] at h
    have h1 : (iso.symm ⟨i, hi⟩ : ↥S) = (iso.symm ⟨j, hj⟩ : ↥S) := Subtype.ext h
    exact congrArg Fin.val (iso.symm.injective h1)
  · intro x hx
    refine ⟨iso ⟨x, hx⟩, Fin.isLt _, ?_⟩
    simp only [dite_eq_left (Fin.isLt _)]
    exact congrArg (fun y : ↥S => (y : α)) (iso.symm_apply_apply ⟨x, hx⟩)

/-- The image of `range i` under a function injective on the first `K ≥ i` indices has `i`
elements. -/
theorem card_image_range_of_inj (e : ℕ → α) {K i : ℕ} (hi : i ≤ K)
    (hinj : ∀ a, a < K → ∀ b, b < K → e a = e b → a = b) :
    ((Finset.range i).image e).card = i := by
  rw [Finset.card_image_of_injOn ?_, Finset.card_range]
  intro a ha b hb h
  exact hinj a (lt_of_lt_of_le (Finset.mem_range.mp ha) hi)
    b (lt_of_lt_of_le (Finset.mem_range.mp hb) hi) h

/-- Images under a function that is injective on both sets commute with their intersection. -/
theorem image_inter_of_injOn (e : ℕ → α) {K : ℕ}
    (hinj : ∀ a, a < K → ∀ b, b < K → e a = e b → a = b) {Y Z : Finset ℕ}
    (hY : Y ⊆ Finset.range K) (hZ : Z ⊆ Finset.range K) :
    (Y ∩ Z).image e = (Y.image e) ∩ (Z.image e) := by
  ext x
  constructor
  · intro h
    obtain ⟨y, hyz, rfl⟩ := Finset.mem_image.mp h
    obtain ⟨hy, hz⟩ := Finset.mem_inter.mp hyz
    exact Finset.mem_inter.mpr
      ⟨Finset.mem_image.mpr ⟨y, hy, rfl⟩, Finset.mem_image.mpr ⟨y, hz, rfl⟩⟩
  · intro h
    obtain ⟨hm1, hm2⟩ := Finset.mem_inter.mp h
    obtain ⟨y, hy, hyx⟩ := Finset.mem_image.mp hm1
    obtain ⟨z, hz, hzx⟩ := Finset.mem_image.mp hm2
    have hzy : z = y :=
      hinj z (Finset.mem_range.mp (hZ hz)) y (Finset.mem_range.mp (hY hy)) (hzx.trans hyx.symm)
    exact Finset.mem_image.mpr ⟨z, Finset.mem_inter.mpr ⟨hzy ▸ hy, hz⟩, hzx⟩

/-! ### One round -/

/-- **The family of one colour in one round.**  `A` is the current base, `S` the selected set
(enumerated by `e`, injective on the first `K` indices), `w` the rank word, `ℓ` the length of a
good prefix, and `r`, `z` the recipe and the rank mask of the colour `b` at that prefix.  The
family is the recipe family of `r` on the mask `z` with the base glued below.  It is
union/intersection-closed; its members lie between `A` and the new base `A ∪ {first ℓ - 1 points}`,
have colour `b`; there are at least `sizeN r z` of them; and the new base can be a member only if
the last letter of the prefix has colour `b`. -/
theorem round_family_spec (c : Finset α → Bool) (A S : Finset α) (e : ℕ → α) (K : ℕ)
    (he_mem : ∀ j, j < K → e j ∈ S) (he_inj : ∀ i, i < K → ∀ j, j < K → e i = e j → i = j)
    (hAS : A ∩ S = ∅) (w : ℕ → Bool) (ℓ : ℕ) (b : Bool) (r : Recipe) (z : ℕ)
    (hℓ : 2 ≤ ℓ) (hℓK : ℓ - 1 ≤ K) (hz : z < 2 ^ 64)
    (hzmask : ∀ i : ℕ, i ∈ bits z ↔ (i < ℓ ∧ w i = b))
    (hword : ∀ Y : Finset α, Y ⊆ S → ∀ i, Y.card = i → i ≤ K → c (A ∪ Y) = w i) :
    UIClosed ((build r z).image fun Y : Finset ℕ => A ∪ Y.image e) ∧
    (∀ X : Finset α, X ∈ (build r z).image (fun Y : Finset ℕ => A ∪ Y.image e) →
      A ⊆ X ∧ X ⊆ A ∪ (Finset.range (ℓ - 1)).image e ∧ c X = b) ∧
    sizeN r z ≤ ((build r z).image fun Y : Finset ℕ => A ∪ Y.image e).card ∧
    (A ∪ (Finset.range (ℓ - 1)).image e ∈
        (build r z).image (fun Y : Finset ℕ => A ∪ Y.image e) → w (ℓ - 1) = b) := by
  classical
  -- every member of the recipe family: inside the first ℓ - 1 ranks, of the colour of its size
  have hmem : ∀ Y : Finset ℕ, Y ∈ build r z → Y ⊆ Finset.range (ℓ - 1) ∧ Y.card < ℓ ∧ w Y.card = b := by
    intro Y hY
    obtain ⟨-, hcard, hne, hsub, htop, -⟩ := recipe_spec r z hz
    have h1 := (hzmask Y.card).mp (hcard Y hY)
    refine ⟨?_, h1.1, h1.2⟩
    by_cases hb : (build r z).Nonempty
    · have h3 := (hzmask _).mp (htop (hne.mp hb))
      exact hsub Y hY |>.trans (Finset.range_subset_range.mpr (by omega))
    · exact absurd ⟨Y, hY⟩ hb
  have hK : ∀ Y : Finset ℕ, Y ∈ build r z → Y ⊆ Finset.range K := fun Y hY =>
    (hmem Y hY).1.trans (Finset.range_subset_range.mpr hℓK)
  have himg : ∀ Y : Finset ℕ, Y ∈ build r z → (Y.image e).card = Y.card ∧ Y.image e ⊆ S := by
    intro Y hY
    have hinj : Set.InjOn e (Y : Set ℕ) := fun a ha a' ha' h =>
      he_inj a (Finset.mem_range.mp (hK Y hY ha)) a' (Finset.mem_range.mp (hK Y hY ha')) h
    exact ⟨Finset.card_image_of_injOn hinj,
      Finset.image_subset_iff.mpr fun j hj => he_mem j (Finset.mem_range.mp (hK Y hY hj))⟩
  -- equal unions with the base: intersect with S (the base misses S)
  have hthrough : ∀ T1 : Finset α, T1 ⊆ S → ∀ T2 : Finset α, A ∪ T1 = A ∪ T2 → T1 = T2 ∩ S := by
    intro T1 hT1 T2 h
    have hnotA : ∀ a : α, a ∈ S → a ∉ A := by
      intro a ha hA
      exact Finset.mem_inter.mpr ⟨hA, ha⟩ |> fun hmem => (by rw [hAS] at hmem; exact Finset.notMem_empty a hmem)
    ext a
    constructor
    · intro ha
      have ha1 : a ∈ S := hT1 ha
      have ha2 : a ∈ A ∪ T2 := by
        rw [← h]
        exact Finset.mem_union_right _ ha
      rcases Finset.mem_union.mp ha2 with hA | hT
      · exact absurd hA (hnotA a ha1)
      · exact Finset.mem_inter.mpr ⟨hT, ha1⟩
    · intro hmem
      obtain ⟨hT, hS'⟩ := Finset.mem_inter.mp hmem
      have ha2 : a ∈ A ∪ T1 := by
        rw [h]
        exact Finset.mem_union_right _ hT
      rcases Finset.mem_union.mp ha2 with hA | hT1
      · exact absurd hA (hnotA a hS')
      · exact hT1
  have hEsub : (Finset.range (ℓ - 1)).image e ⊆ S :=
    Finset.image_subset_iff.mpr fun j hj => he_mem j (lt_of_lt_of_le (Finset.mem_range.mp hj) hℓK)
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- closed under union and intersection
    intro X hX Y hY
    obtain ⟨Y1, hY1, rfl⟩ := Finset.mem_image.mp hX
    obtain ⟨Y2, hY2, rfl⟩ := Finset.mem_image.mp hY
    obtain ⟨hc, hi⟩ := (recipe_spec r z hz).1 hY1 hY2
    constructor
    · refine Finset.mem_image.mpr ⟨Y1 ∪ Y2, hc, ?_⟩
      ext x
      simp only [Finset.mem_union, Finset.image_union, Finset.mem_image]
      constructor
      · rintro (hA | (⟨a, ha1, rfl⟩ | ⟨a, ha2, rfl⟩))
        · exact Or.inl (Or.inl hA)
        · exact Or.inl (Or.inr ⟨a, ha1, rfl⟩)
        · exact Or.inr (Or.inr ⟨a, ha2, rfl⟩)
      · rintro ((hA | ⟨a, ha, rfl⟩) | (hA | ⟨a, ha, rfl⟩))
        · exact Or.inl hA
        · exact Or.inr (Or.inl ⟨a, ha, rfl⟩)
        · exact Or.inl hA
        · exact Or.inr (Or.inr ⟨a, ha, rfl⟩)
    · refine Finset.mem_image.mpr ⟨Y1 ∩ Y2, hi, ?_⟩
      rw [image_inter_of_injOn e he_inj (hK Y1 hY1) (hK Y2 hY2)]
      ext x
      simp only [Finset.mem_union, Finset.mem_inter]
      tauto
  · -- members: above the base, inside the new base, of the right colour
    intro X hX
    obtain ⟨Y, hY, rfl⟩ := Finset.mem_image.mp hX
    obtain ⟨hYr, -, hwc⟩ := hmem Y hY
    obtain ⟨hic, his⟩ := himg Y hY
    have hcard : Y.card ≤ K := by
      have h3 := Finset.card_le_card hYr
      rw [Finset.card_range] at h3
      omega
    refine ⟨Finset.subset_union_left,
      Finset.union_subset_union Finset.Subset.rfl
        (Finset.image_subset_iff.mpr fun j hj => Finset.mem_image.mpr ⟨j, hYr hj, rfl⟩), ?_⟩
    rw [hword _ his Y.card hic hcard]
    exact hwc
  · -- the certified size
    have hinj : Set.InjOn (fun Y : Finset ℕ => A ∪ Y.image e) (build r z) := by
      intro Y1 hY1 Y2 hY2 h
      have h1 : Y1.image e = Y2.image e :=
        (hthrough _ (himg Y1 hY1).2 _ h).trans (Finset.inter_eq_left.mpr (himg Y2 hY2).2)
      apply Finset.ext
      intro j
      constructor
      · intro hj
        have hj1 : e j ∈ Y1.image e := Finset.mem_image.mpr ⟨j, hj, rfl⟩
        rw [h1] at hj1
        obtain ⟨j', hmem', hj'j⟩ := Finset.mem_image.mp hj1
        have heq : j' = j :=
          he_inj j' (Finset.mem_range.mp (hK Y2 hY2 hmem')) j (Finset.mem_range.mp (hK Y1 hY1 hj)) hj'j
        exact heq ▸ hmem'
      · intro hj
        have hj2 : e j ∈ Y2.image e := Finset.mem_image.mpr ⟨j, hj, rfl⟩
        rw [← h1] at hj2
        obtain ⟨j', hmem', hj'j⟩ := Finset.mem_image.mp hj2
        have heq : j' = j :=
          he_inj j' (Finset.mem_range.mp (hK Y1 hY1 hmem')) j (Finset.mem_range.mp (hK Y2 hY2 hj)) hj'j
        exact heq ▸ hmem'
    rw [Finset.card_image_of_injOn hinj]
    exact (recipe_spec r z hz).2.2.2.2.2
  · -- the new base is a member only if the last letter of the prefix has colour b
    intro hA
    obtain ⟨Y, hY, hYe⟩ := Finset.mem_image.mp hA
    have h1 : Y.image e = (Finset.range (ℓ - 1)).image e :=
      (hthrough _ (himg Y hY).2 _ hYe).trans (Finset.inter_eq_left.mpr hEsub)
    have h2 : Y.card = ℓ - 1 := by
      rw [← (himg Y hY).1, h1, card_image_range_of_inj e hℓK he_inj]
    rw [← h2]
    exact (hmem Y hY).2.2

/-! ### The rounds -/

/-- The stopping arithmetic of a run: the remaining pool `q'c`, the consumed points `ec + u'`. -/
theorem rounds_stop_arithmetic {qc q'c ec n u' : ℕ} (hstop : q'c < n + u') (hcard : q'c + ec = qc)
    (_he : 1 ≤ ec) : qc < n + ec + u' := by omega

/-- **The count of a round plus the later rounds.**  A round on `ℓ - 1` fresh points contributes
the certified paired size `v₀ + v₁` (at least `611 ℓ / 500`), the later rounds `h₀ + h₁` for `u'`
points, and the merge loses at most `i₀ + i₁ ≤ 1` members in total. -/
theorem rounds_arithmetic {u' f0 f1 h0 h1 g0 i0 g1 i1 v0 v1 ℓ : ℕ} (h1ℓ : 1 ≤ ℓ - 1)
    (hval : 611 * ℓ ≤ 500 * (v0 + v1)) (hf0 : v0 ≤ f0) (hf1 : v1 ≤ f1)
    (hh : 611 * u' ≤ 500 * (h0 + h1)) (hg0 : g0 + i0 = f0 + h0) (hg1 : g1 + i1 = f1 + h1)
    (_hle0 : i0 ≤ 1) (_hle1 : i1 ≤ 1) (hjoint : i0 + i1 ≤ 1) :
    611 * ((ℓ - 1) + u') ≤ 500 * (g0 + g1) := by omega

/-- The result of a run of the rounds with colouring `c`, pool bound `N`, base `A` and pool `Q`:
the consumed points `U` and two families `G0`, `G1`, one per colour. -/
structure Run (c : Finset α → Bool) (N : ℕ) (A Q U : Finset α) (G0 G1 : Finset (Finset α)) : Prop where
  /-- The consumed points come from the pool. -/
  sub : U ⊆ Q
  /-- The run stops only when fewer than `N` pool points remain. -/
  stop : Q.card < N + U.card
  /-- Every member of a family contains the base and lies inside the base plus the consumed
  points. -/
  mem0 : ∀ X ∈ G0, A ⊆ X ∧ X ⊆ A ∪ U
  mem1 : ∀ X ∈ G1, A ⊆ X ∧ X ⊆ A ∪ U
  /-- Both families are union/intersection-closed. -/
  closed0 : UIClosed G0
  closed1 : UIClosed G1
  /-- The families are monochromatic. -/
  mono0 : ∀ X ∈ G0, c X = false
  mono1 : ∀ X ∈ G1, c X = true
  /-- **The count**: the paired size of the two families is at least `611 / 500` per consumed
  point. -/
  count : 611 * U.card ≤ 500 * (G0.card + G1.card)

/-- **The rounds exist.**  For a passing certificate tree of depth `K` (at most `63`, so that the
masks of its prefixes fit in 64 bits), any base and any pool. -/
theorem rounds_exist (c : Finset α → Bool) (tree : Cert) (K : ℕ)
    (hok : ok 0 0 0 (Cert.node tree (mirror tree)) = true) (hdepth : depth tree ≤ K)
    (h63 : depth tree ≤ 63) (hK : 0 < K) (N : ℕ) (hN : need K K ≤ N) :
    ∀ (m : ℕ) (A Q : Finset α), Q.card = m → Disjoint A Q →
      ∃ U G0 G1, Run c N A Q U G0 G1 := by
  classical
  intro m
  refine Nat.strong_induction_on m fun m ih => ?_
  intro A Q hQ hAQ
  by_cases hQN : Q.card < N
  · -- the pool is too small: stop with nothing consumed
    refine ⟨∅, ∅, ∅, ⟨Finset.empty_subset _, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
    · simpa using hQN
    · intro X hX
      exact absurd hX (Finset.notMem_empty X)
    · intro X hX
      exact absurd hX (Finset.notMem_empty X)
    · intro _ hX _ _
      exact absurd hX (Finset.notMem_empty _)
    · intro _ hX _ _
      exact absurd hX (Finset.notMem_empty _)
    · intro X hX
      exact absurd hX (Finset.notMem_empty X)
    · intro X hX
      exact absurd hX (Finset.notMem_empty X)
    · simp
  · -- one round
    have hNQ : N ≤ Q.card := by omega
    obtain ⟨S, hSQ, hScard, hspec⟩ :=
      select_rank_homogeneous K α (fun Z => c (A ∪ Z)) Q (hN.trans hNQ)
    obtain ⟨e, he_mem, he_inj, he_onto⟩ := exists_enumeration S K hScard hK
    have hE_sub : ∀ i, i ≤ K → (Finset.range i).image e ⊆ S := fun i hi =>
      Finset.image_subset_iff.mpr fun j hj => he_mem j (lt_of_lt_of_le (Finset.mem_range.mp hj) hi)
    have hE_card : ∀ i, i ≤ K → ((Finset.range i).image e).card = i := fun i hi =>
      card_image_range_of_inj e hi he_inj
    have hAS : A ∩ S = ∅ := by
      have hd := Finset.disjoint_left.mp (hAQ.mono Finset.Subset.rfl hSQ)
      refine Finset.eq_empty_iff_forall_notMem.mpr fun a ha => ?_
      obtain ⟨h1, h2⟩ := Finset.mem_inter.mp ha
      exact hd h1 h2
    -- the rank word of the selected set
    have hword : ∀ Y : Finset α, Y ⊆ S → ∀ i, Y.card = i → i ≤ K →
        c (A ∪ Y) = c (A ∪ (Finset.range i).image e) := by
      intro Y hYS i hYi hi
      have h1 := hspec Y (Finset.mem_powerset.mpr hYS) ((Finset.range i).image e)
        (Finset.mem_powerset.mpr (hE_sub i hi)) (hYi.trans (hE_card i hi).symm)
      exact h1
    -- the good prefix
    obtain ⟨ℓ, r0, r1, h2ℓ, hℓK, hval⟩ :=
      cert_sound tree (fun i => c (A ∪ (Finset.range i).image e)) hok
    have hℓ1K : ℓ - 1 ≤ K := by omega
    have hℓ64 : ℓ ≤ 64 := by omega
    have h1ℓ : 1 ≤ ℓ - 1 := by omega
    have hz : ∀ b : Bool, maskOf (fun i => c (A ∪ (Finset.range i).image e)) ℓ b < 2 ^ 64 := by
      intro b
      exact lt_of_lt_of_le (maskOf_lt _ b ℓ) ((Nat.pow_le_pow_iff_right (by norm_num)).mpr hℓ64)
    -- the two families of the round
    obtain ⟨hF0c, hF0m, hF0s, hF0j⟩ :=
      round_family_spec c A S e K he_mem he_inj hAS _ ℓ false r0 _ h2ℓ hℓ1K (hz false)
        (fun i => mem_bits_maskOf hℓ64) hword
    obtain ⟨hF1c, hF1m, hF1s, hF1j⟩ :=
      round_family_spec c A S e K he_mem he_inj hAS _ ℓ true r1 _ h2ℓ hℓ1K (hz true)
        (fun i => mem_bits_maskOf hℓ64) hword
    -- the new base and the new pool
    have hES : (Finset.range (ℓ - 1)).image e ⊆ S := hE_sub (ℓ - 1) hℓ1K
    have hAS' : Disjoint (A ∪ (Finset.range (ℓ - 1)).image e)
        (Q \ (Finset.range (ℓ - 1)).image e) := by
      rw [Finset.disjoint_left]
      intro a ha haQ
      rcases Finset.mem_union.mp ha with ha | ha
      · exact (Finset.disjoint_left.mp hAQ) ha ((Finset.mem_sdiff.mp haQ).1)
      · exact (Finset.mem_sdiff.mp haQ).2 ha
    have hQ'card : (Q \ (Finset.range (ℓ - 1)).image e).card +
        ((Finset.range (ℓ - 1)).image e).card = Q.card :=
      Finset.card_sdiff_add_card_eq_card (hES.trans hSQ)
    have hm' : (Q \ (Finset.range (ℓ - 1)).image e).card < m := by
      rw [hE_card (ℓ - 1) hℓ1K, hQ] at hQ'card
      omega
    obtain ⟨U', H0, H1, hU'Q, hstop, hH0mem, hH1mem, hH0cl, hH1cl, hH0mono, hH1mono, hHcount⟩ :=
      ih _ hm' (A ∪ (Finset.range (ℓ - 1)).image e) (Q \ (Finset.range (ℓ - 1)).image e) rfl hAS'
    have hdisj : Disjoint ((Finset.range (ℓ - 1)).image e) U' := by
      rw [Finset.disjoint_left]
      intro a ha haU'
      exact (Finset.mem_sdiff.mp (hU'Q haU')).2 ha
    have hUcard : ((Finset.range (ℓ - 1)).image e ∪ U').card = (ℓ - 1) + U'.card := by
      rw [Finset.card_union_of_disjoint hdisj, hE_card (ℓ - 1) hℓ1K]
    -- the merge, for one colour
    have hmerge : ∀ (b : Bool) (F Hb : Finset (Finset α)),
        UIClosed F → (∀ X ∈ F, A ⊆ X ∧ X ⊆ A ∪ (Finset.range (ℓ - 1)).image e ∧ c X = b) →
        (∀ X ∈ Hb, A ∪ (Finset.range (ℓ - 1)).image e ⊆ X ∧
          X ⊆ (A ∪ (Finset.range (ℓ - 1)).image e) ∪ U') →
        UIClosed Hb → (∀ X ∈ Hb, c X = b) →
        (A ∪ (Finset.range (ℓ - 1)).image e ∈ F → c (A ∪ (Finset.range (ℓ - 1)).image e) = b) →
        UIClosed (F ∪ Hb) ∧
        (∀ X ∈ F ∪ Hb, A ⊆ X ∧ X ⊆ A ∪ ((Finset.range (ℓ - 1)).image e ∪ U')) ∧
        (∀ X ∈ F ∪ Hb, c X = b) ∧
        ((F ∪ Hb).card + (F ∩ Hb).card = F.card + Hb.card) ∧
        ((F ∩ Hb).card ≤ 1 ∧ ((F ∩ Hb).Nonempty → c (A ∪ (Finset.range (ℓ - 1)).image e) = b)) := by
      intro b F Hb hFc hFm hHm hHc hHmono hFj
      have hXe : ∀ X : Finset α, X ∈ F ∩ Hb → X = A ∪ (Finset.range (ℓ - 1)).image e := by
        intro X hX
        obtain ⟨h1, h2⟩ := Finset.mem_inter.mp hX
        exact Finset.Subset.antisymm ((hFm X h1).2.1) ((hHm X h2).1)
      refine ⟨UIClosed_union_of_le hFc hHc
        (fun X hX Y hY => (hFm X hX).2.1.trans (hHm Y hY).1), ?_, ?_, Finset.card_union_add_card_inter F Hb,
        ⟨Finset.card_le_one.mpr fun X hX Y hY => hXe X hX |>.trans (hXe Y hY).symm, ?_⟩⟩
      · intro X hX
        rcases Finset.mem_union.mp hX with h | h
        · obtain ⟨h1, h2, -⟩ := hFm X h
          refine ⟨h1, fun x hx => ?_⟩
          rcases Finset.mem_union.mp (h2 hx) with hA | hE
          · exact Finset.mem_union_left _ hA
          · exact Finset.mem_union_right _ (Finset.mem_union_left _ hE)
        · obtain ⟨h1, h2⟩ := hHm X h
          refine ⟨Finset.Subset.trans Finset.subset_union_left h1, ?_⟩
          rw [← Finset.union_assoc]
          exact h2
      · intro X hX
        rcases Finset.mem_union.mp hX with h | h
        · exact (hFm X h).2.2
        · exact hHmono X h
      · rintro ⟨X, hX⟩
        obtain ⟨h1, -⟩ := Finset.mem_inter.mp hX
        exact hFj (hXe X hX ▸ h1)
    obtain ⟨hG0c, hG0m, hG0mono, hG0card, hG0le, hG0j⟩ :=
      hmerge false _ _ hF0c hF0m hH0mem hH0cl hH0mono (fun h => hF0j h)
    obtain ⟨hG1c, hG1m, hG1mono, hG1card, hG1le, hG1j⟩ :=
      hmerge true _ _ hF1c hF1m hH1mem hH1cl hH1mono (fun h => hF1j h)
    -- the shared member can occur for at most one colour
    have hjoint : ((build r0 (maskOf (fun i => c (A ∪ (Finset.range i).image e)) ℓ false)).image
          (fun Y : Finset ℕ => A ∪ Y.image e) ∩ H0).card +
        ((build r1 (maskOf (fun i => c (A ∪ (Finset.range i).image e)) ℓ true)).image
          (fun Y : Finset ℕ => A ∪ Y.image e) ∩ H1).card ≤ 1 := by
      by_contra hcon
      have h01 : ((build r0 (maskOf (fun i => c (A ∪ (Finset.range i).image e)) ℓ false)).image
          (fun Y : Finset ℕ => A ∪ Y.image e) ∩ H0).card = 1 := by omega
      have h11 : ((build r1 (maskOf (fun i => c (A ∪ (Finset.range i).image e)) ℓ true)).image
          (fun Y : Finset ℕ => A ∪ Y.image e) ∩ H1).card = 1 := by omega
      have h0ne : ((build r0 (maskOf (fun i => c (A ∪ (Finset.range i).image e)) ℓ false)).image
          (fun Y : Finset ℕ => A ∪ Y.image e) ∩ H0).Nonempty := by
        by_contra h0
        rw [Finset.not_nonempty_iff_eq_empty.mp h0, Finset.card_empty] at h01
        exact absurd h01 (by decide)
      have h1ne : ((build r1 (maskOf (fun i => c (A ∪ (Finset.range i).image e)) ℓ true)).image
          (fun Y : Finset ℕ => A ∪ Y.image e) ∩ H1).Nonempty := by
        by_contra h1
        rw [Finset.not_nonempty_iff_eq_empty.mp h1, Finset.card_empty] at h11
        exact absurd h11 (by decide)
      rw [hG0j h0ne] at hG1j
      exact Bool.noConfusion (hG1j h1ne)
    -- the result of the run
    refine ⟨(Finset.range (ℓ - 1)).image e ∪ U', _, _, ?_, ?_, hG0m, hG1m, hG0c, hG1c, hG0mono, hG1mono, ?_⟩
    · exact Finset.union_subset (hES.trans hSQ) (hU'Q.trans Finset.sdiff_subset)
    · rw [hUcard, ← hE_card (ℓ - 1) hℓ1K, ← Nat.add_assoc]
      exact rounds_stop_arithmetic hstop hQ'card (by rw [hE_card (ℓ - 1) hℓ1K]; exact h1ℓ)
    · rw [hUcard]
      exact rounds_arithmetic h1ℓ hval hF0s hF1s hHcount hG0card hG1card hG0le hG1le hjoint

/-- **A big monochromatic closed family.**  From a pool of `Q.card` points: one colour has a
union/intersection-closed family of at least `611 / 1000` per guaranteed consumed point. -/
theorem exists_big_family (c : Finset α → Bool) (tree : Cert)
    (hok : ok 0 0 0 (Cert.node tree (mirror tree)) = true) (h63 : depth tree ≤ 63)
    (Q : Finset α) :
    ∃ (b : Bool) (G : Finset (Finset α)), UIClosed G ∧ (∀ X ∈ G, c X = b) ∧
      611 * (Q.card + 1 - need (depth tree) (depth tree)) ≤ 1000 * G.card := by
  classical
  have hK : 0 < depth tree := by
    obtain ⟨ℓ, -, -, h2, hℓ, -⟩ := cert_sound tree (fun _ => false) hok
    omega
  obtain ⟨U, G0, G1, -, hstop, -, -, h0cl, h1cl, h0mono, h1mono, hcount⟩ :=
    rounds_exist c tree (depth tree) hok (Nat.le_refl _) h63 hK _ (Nat.le_refl _) Q.card ∅ Q rfl
      (by simp)
  have hmax0 : G0.card ≤ max G0.card G1.card := le_max_left _ _
  have hmax1 : G1.card ≤ max G0.card G1.card := le_max_right _ _
  have h1 : 611 * (Q.card + 1 - need (depth tree) (depth tree)) ≤ 1000 * max G0.card G1.card := by
    omega
  by_cases h : G1.card ≤ G0.card
  · rw [Nat.max_eq_left h] at h1
    exact ⟨false, G0, h0cl, h0mono, h1⟩
  · rw [Nat.max_eq_right (by omega)] at h1
    exact ⟨true, G1, h1cl, h1mono, h1⟩

end Transfer

end Erdos1183
