module

public import Mathlib

public import Erdos1183.Doubling

/-!
# Bridge to the pinned upstream Erdős #1183 statement

The upstream file `FormalConjectures/ErdosProblems/1183.lean` (google-deepmind/formal-conjectures)
defines `IsMonochromatic`, `f` and `F`; those three definitions are copied verbatim below into
the namespace `Erdos1183.Upstream`.  `scripts/check_statements.py` compares their text with the
vendored copy `UPSTREAM_1183.lean` word for word; that is a text comparison, not a kernel check.
No theorem of this project restates or re-proves an upstream theorem.  The bridge is:

* for **every** 2-colouring `c` of the subsets of `Fin n`,
  `f n ≤ max (H (sizeSet c false)) (H (sizeSet c true))`: every monochromatic closed family of
  colour `b` has its sizes in `sizeSet c b`, so the extremal function `H` bounds each colour, and
  `f n` is at most the size of any one closed monochromatic family;
* for a **rank colouring** (a colouring that depends only on `|A|`, i.e. a binary word
  `w : Fin (n+1) → Bool`), `sizeSet (rankColoring w) b = ranks w b`,
  `f n ≤ max (H (ranks w false)) (H (ranks w true))`, and the maximal monochromatic closed
  family of colour `b` has **exactly** `H (ranks w b)` members: the rank-colouring reduction of
  the problem to binary words.
-/

@[expose] public section

open Filter Asymptotics

open scoped Classical

namespace Erdos1183.Upstream

/-! ### Upstream definitions (verbatim) -/

/-- A family `ℱ` of subsets is monochromatic for the colouring `c` if all its members have the
same colour. -/
def IsMonochromatic {n : ℕ} (c : Finset (Fin n) → Bool) (ℱ : Finset (Finset (Fin n))) : Prop :=
  ∃ b : Bool, ∀ A ∈ ℱ, c A = b

/-- $f(n)$: the largest $m$ such that every $2$-colouring `c` of the subsets of
$\{1,\ldots,n\}$ has a monochromatic family of at least $m$ sets that is closed under unions and
intersections (`IsSublattice`). -/
noncomputable def f (n : ℕ) : ℕ :=
  sSup {m : ℕ | ∀ c : Finset (Fin n) → Bool, ∃ ℱ : Finset (Finset (Fin n)),
    m ≤ ℱ.card ∧ IsMonochromatic c ℱ ∧ IsSublattice (ℱ : Set (Finset (Fin n)))}

/-- $F(n)$: the same as $f(n)$, except that the family is only required to be closed under
unions (`SupClosed`). -/
noncomputable def F (n : ℕ) : ℕ :=
  sSup {m : ℕ | ∀ c : Finset (Fin n) → Bool, ∃ ℱ : Finset (Finset (Fin n)),
    m ≤ ℱ.card ∧ IsMonochromatic c ℱ ∧ SupClosed (ℱ : Set (Finset (Fin n)))}

/-! ### Size sets and rank colourings -/

/-- The sizes of the colour-`b` subsets under `c`. -/
def sizeSet {n : ℕ} (c : Finset (Fin n) → Bool) (b : Bool) : Finset ℕ :=
  ((Finset.univ : Finset (Finset (Fin n))).filter fun A => c A = b).image Finset.card

/-- The rank colouring of a binary word `w` of length `n + 1`: `A` gets colour `w |A|`. -/
def rankColoring {n : ℕ} (w : Fin (n + 1) → Bool) : Finset (Fin n) → Bool :=
  fun A => if h : A.card < n + 1 then w ⟨A.card, h⟩ else false

/-- The ranks (positions) of colour `b` in the word `w`. -/
def ranks {n : ℕ} (w : Fin (n + 1) → Bool) (b : Bool) : Finset ℕ :=
  ((Finset.univ : Finset (Fin (n + 1))).filter fun k => w k = b).image Fin.val

theorem card_le_n {n : ℕ} (A : Finset (Fin n)) : A.card < n + 1 := by
  have h := Finset.card_le_univ A
  rw [Fintype.card_fin] at h
  omega

theorem rankColoring_apply {n : ℕ} (w : Fin (n + 1) → Bool) (A : Finset (Fin n)) :
    rankColoring w A = w ⟨A.card, card_le_n A⟩ := by
  simp only [rankColoring]
  split
  · rfl
  · exact absurd (card_le_n A) ‹_›

theorem card_filter_lt {n j : ℕ} (hj : j ≤ n) :
    (Finset.univ.filter (fun i : Fin n => (i : ℕ) < j)).card = j :=
  Finset.card_eq_of_bijective (fun i hi => (⟨i, lt_of_lt_of_le hi hj⟩ : Fin n))
    (fun a ha => ⟨a.val, (Finset.mem_filter.mp ha).2, by apply Fin.ext; rfl⟩)
    (fun i hi => Finset.mem_filter.mpr ⟨Finset.mem_univ _, by simpa using hi⟩)
    (fun i _ j _ h => by
      have hv := Fin.val_injective (congrArg Fin.val h)
      simpa using hv)

theorem mem_sizeSet_iff {n : ℕ} {c : Finset (Fin n) → Bool} {b : Bool} {k : ℕ} :
    k ∈ sizeSet c b ↔ ∃ A : Finset (Fin n), c A = b ∧ A.card = k := by
  constructor
  · intro h
    obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp h
    exact ⟨A, (Finset.mem_filter.mp hA).2, rfl⟩
  · rintro ⟨A, hA, rfl⟩
    exact Finset.mem_image.mpr ⟨A, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hA⟩, rfl⟩

/-- **For a rank colouring the colour-`b` size set is exactly the rank set of colour `b`.** -/
theorem sizeSet_rankColoring {n : ℕ} (w : Fin (n + 1) → Bool) (b : Bool) :
    sizeSet (rankColoring w) b = ranks w b := by
  ext k
  rw [mem_sizeSet_iff]
  constructor
  · rintro ⟨A, hA, hAk⟩
    subst hAk
    rw [rankColoring_apply] at hA
    exact Finset.mem_image.mpr ⟨⟨A.card, card_le_n A⟩,
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, hA⟩, rfl⟩
  · intro h
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp h
    have hjlt : (j : ℕ) < n + 1 := Fin.isLt j
    have hjn : (j : ℕ) ≤ n := by omega
    have hc := card_filter_lt hjn
    refine ⟨Finset.univ.filter (fun i : Fin n => (i : ℕ) < j), ?_, hc⟩
    rw [rankColoring_apply]
    exact congrArg w (Fin.ext hc) |>.trans (Finset.mem_filter.mp hj).2

/-! ### Relabelling families of naturals into `Fin n` -/

/-- A family of sets of naturals all of whose members have at most `n` elements can be
relabelled into a family over `Fin n` with the same cardinality, closure and sizes. -/
theorem exists_transfer_fin {n : ℕ} (G : Finset (Finset ℕ))
    (hG : UIClosed G) (hle : ∀ A ∈ G, A.card ≤ n) :
    ∃ G' : Finset (Finset (Fin n)), UIClosed G' ∧
      (∀ X ∈ G', ∃ A ∈ G, X.card = A.card) ∧ G'.card = G.card := by
  have hAsub : ∀ A ∈ G, A ⊆ G.biUnion id := fun A hA => Finset.subset_biUnion_of_mem id hA
  have hcardU : (G.biUnion id).card ≤ n := by
    by_cases hGne : G.Nonempty
    · have hU : G.biUnion id ∈ G := UIClosed.biUnion_mem hG (fun _ h => h) hGne
      exact hle _ hU
    · have h0 : G = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun A hA => hGne ⟨A, hA⟩
      subst h0
      simp
  have hcardU' : Fintype.card ↥(G.biUnion id) ≤ n := by
    rw [Fintype.card_coe]
    exact hcardU
  let e : ↥(G.biUnion id) ≃ Fin (Fintype.card ↥(G.biUnion id)) := Fintype.equivFin _
  by_cases hUne : (G.biUnion id).Nonempty
  · have x0 : ↥(G.biUnion id) := ⟨hUne.choose, hUne.choose_spec⟩
    let g : ℕ → Fin n := fun x =>
      if h : x ∈ G.biUnion id then Fin.castLE hcardU' (e ⟨x, h⟩) else Fin.castLE hcardU' (e x0)
    have hginj : ∀ x ∈ G.biUnion id, ∀ y ∈ G.biUnion id, g x = g y → x = y := by
      intro x hx y hy hxy
      have h1 : g x = Fin.castLE hcardU' (e ⟨x, hx⟩) := by
        unfold g
        split
        · rfl
        · exact absurd hx (by assumption)
      have h2 : g y = Fin.castLE hcardU' (e ⟨y, hy⟩) := by
        unfold g
        split
        · rfl
        · exact absurd hy (by assumption)
      rw [h1, h2] at hxy
      simpa [Fin.val_castLE] using hxy
    have hsubU : ∀ A ∈ G, ∀ x ∈ A, x ∈ G.biUnion id := fun A hA x hx => hAsub A hA hx
    refine ⟨G.image fun A => A.image g, ?_, ?_, ?_⟩
    · intro X hX Y hY
      obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp hX
      obtain ⟨B, hB, rfl⟩ := Finset.mem_image.mp hY
      constructor
      · exact Finset.mem_image.mpr ⟨A ∪ B, (hG hA hB).1, (Finset.image_union _ _)⟩
      · refine Finset.mem_image.mpr ⟨A ∩ B, (hG hA hB).2, ?_⟩
        apply Finset.Subset.antisymm
        · intro z hz
          obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hz
          exact Finset.mem_inter.mpr ⟨Finset.mem_image.mpr ⟨x, (Finset.mem_inter.mp hx).1, rfl⟩,
            Finset.mem_image.mpr ⟨x, (Finset.mem_inter.mp hx).2, rfl⟩⟩
        · intro z hz
          obtain ⟨h1, h2⟩ := Finset.mem_inter.mp hz
          obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp h1
          obtain ⟨y, hy, hyx⟩ := Finset.mem_image.mp h2
          have hxy : x = y := hginj x (hsubU A hA x hx) y (hsubU B hB y hy) hyx.symm
          exact Finset.mem_image.mpr ⟨x, Finset.mem_inter.mpr ⟨hx, hxy ▸ hy⟩, rfl⟩
    · intro X hX
      obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp hX
      rw [Finset.card_image_of_injOn
        (fun x hx y hy h => hginj x (hsubU A hA x hx) y (hsubU A hA y hy) h)]
      exact ⟨A, hA, rfl⟩
    · rw [Finset.card_image_of_injOn]
      intro A hA B hB hab
      have hab' : A.image g = B.image g := hab
      apply Finset.Subset.antisymm
      · intro x hx
        have hxg : g x ∈ B.image g := by
          rw [← hab']
          exact Finset.mem_image.mpr ⟨x, hx, rfl⟩
        obtain ⟨y, hy, hyx⟩ := Finset.mem_image.mp hxg
        exact (hginj x (hsubU A hA x hx) y (hsubU B hB y hy) hyx.symm) ▸ hy
      · intro y hy
        have hyg : g y ∈ A.image g := by
          rw [hab']
          exact Finset.mem_image.mpr ⟨y, hy, rfl⟩
        obtain ⟨x, hx, hxy⟩ := Finset.mem_image.mp hyg
        exact (hginj y (hsubU B hB y hy) x (hsubU A hA x hx) hxy.symm) ▸ hx
  · have hU0 : G.biUnion id = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun x hx => hUne ⟨x, hx⟩
    have hF1 : ∀ A ∈ G, A = ∅ := fun A hA => Finset.eq_empty_iff_forall_notMem.mpr
      (fun x hx => absurd (hAsub A hA hx) (by rw [hU0]; exact Finset.notMem_empty x))
    have hFcard : G.card ≤ 1 := by
      rw [Finset.card_le_one]
      intro A hA B hB
      rw [hF1 A hA, hF1 B hB]
    refine ⟨G.image fun _ => (∅ : Finset (Fin n)), ?_, ?_, ?_⟩
    · intro X hX Y hY
      obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp hX
      obtain ⟨B, hB, rfl⟩ := Finset.mem_image.mp hY
      exact ⟨Finset.mem_image.mpr ⟨A ∪ B, (hG hA hB).1, by simp⟩,
        Finset.mem_image.mpr ⟨A ∩ B, (hG hA hB).2, by simp⟩⟩
    · intro X hX
      obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp hX
      exact ⟨A, hA, by rw [hF1 A hA]; simp⟩
    · rw [Finset.card_image_of_injOn]
      intro A hA B hB _
      rw [hF1 A hA, hF1 B hB]

/-! ### The bridge -/

theorem UIClosed_of_isSublattice {n : ℕ} {ℱ : Finset (Finset (Fin n))}
    (h : IsSublattice ((ℱ : Set (Finset (Fin n))))) : UIClosed ℱ :=
  fun _ hA _ hB => ⟨h.1 hA hB, h.2 hA hB⟩

theorem isSublattice_of_UIClosed {n : ℕ} {ℱ : Finset (Finset (Fin n))}
    (h : UIClosed ℱ) : IsSublattice ((ℱ : Set (Finset (Fin n)))) :=
  ⟨fun _ hA _ hB => h (Finset.mem_coe.mp hA) (Finset.mem_coe.mp hB) |>.1,
    fun _ hA _ hB => h (Finset.mem_coe.mp hA) (Finset.mem_coe.mp hB) |>.2⟩

/-- **Every monochromatic union/intersection-closed family of colour `b` is bounded by
`H (sizeSet c b)`.** -/
theorem mono_family_le {n : ℕ} {c : Finset (Fin n) → Bool} {b : Bool}
    {ℱ : Finset (Finset (Fin n))} (hb : ∀ A ∈ ℱ, c A = b)
    (hclosed : IsSublattice ((ℱ : Set (Finset (Fin n))))) : ℱ.card ≤ H (sizeSet c b) :=
  H_ge_general (UIClosed_of_isSublattice hclosed)
    (fun A hA => mem_sizeSet_iff.mpr ⟨A, hb A hA, rfl⟩)

/-- **Bridge to the upstream function `f`**: for every 2-colouring `c` of the subsets of `Fin n`,
`f n ≤ max (H (sizeSet c false)) (H (sizeSet c true))`.  A closed monochromatic family of colour
`b` has at most `H (sizeSet c b)` members, and `f n` is at most the size of any one such
family. -/
theorem f_le_H_max_thm {n : ℕ} (c : Finset (Fin n) → Bool) :
    f n ≤ max (H (sizeSet c false)) (H (sizeSet c true)) := by
  apply csSup_le ⟨0, fun _ => ⟨∅, le_refl 0, ⟨false, fun A hA => absurd hA (Finset.notMem_empty A)⟩,
    ⟨fun _ h => absurd h (Finset.notMem_empty _), fun _ h => absurd h (Finset.notMem_empty _)⟩⟩⟩
  intro m hm
  obtain ⟨ℱ, hcard, hmono, hsub⟩ := hm c
  obtain ⟨b, hb⟩ := hmono
  have h1 : ℱ.card ≤ H (sizeSet c b) := mono_family_le hb hsub
  cases b
  · exact hcard.trans (h1.trans (le_max_left _ _))
  · exact hcard.trans (h1.trans (le_max_right _ _))

/-- **The rank-colouring reduction**: for every binary word `w` of length `n + 1`,
`f n ≤ max (H (ranks w false)) (H (ranks w true))`. -/
theorem f_le_ranks_thm {n : ℕ} (w : Fin (n + 1) → Bool) :
    f n ≤ max (H (ranks w false)) (H (ranks w true)) := by
  have h := f_le_H_max_thm (rankColoring w)
  rwa [sizeSet_rankColoring, sizeSet_rankColoring] at h

/-- **For a rank colouring, the maximal monochromatic closed family of colour `b` has exactly
`H (ranks w b)` members**: some union/intersection-closed family all of whose members have
colour `b` (hence monochromatic for `rankColoring w`) has `H (ranks w b)` members.  The upper
bound is `mono_family_le`. -/
theorem rank_family_attains_thm {n : ℕ} (w : Fin (n + 1) → Bool) (b : Bool) :
    ∃ ℱ : Finset (Finset (Fin n)),
      (∀ A ∈ ℱ, rankColoring w A = b) ∧
      IsMonochromatic (rankColoring w) ℱ ∧ IsSublattice ((ℱ : Set (Finset (Fin n)))) ∧
        ℱ.card = H (ranks w b) := by
  obtain ⟨G, hG, hs, hcardG⟩ := H_spec (ranks w b)
  have hle : ∀ A ∈ G, A.card ≤ n := by
    intro A hA
    obtain ⟨j, -, hjc⟩ := Finset.mem_image.mp (hs A hA)
    rw [← hjc]
    exact Nat.lt_succ_iff.mp (Fin.isLt j)
  obtain ⟨G', hG'closed, hs', hcardG'⟩ := exists_transfer_fin G hG hle
  have hcolour : ∀ X ∈ G', rankColoring w X = b := by
    intro X hX
    obtain ⟨A, hA, hXA⟩ := hs' X hX
    have hmem : X.card ∈ ranks w b := by
      rw [hXA]
      exact hs A hA
    obtain ⟨j, hj, hjc⟩ := Finset.mem_image.mp hmem
    show rankColoring w X = b
    rw [rankColoring_apply]
    have he : (⟨X.card, card_le_n X⟩ : Fin (n + 1)) = j := Fin.ext hjc.symm
    rw [he]
    exact (Finset.mem_filter.mp hj).2
  exact ⟨G', hcolour, ⟨b, hcolour⟩, isSublattice_of_UIClosed hG'closed, hcardG'.trans hcardG⟩

end Erdos1183.Upstream
