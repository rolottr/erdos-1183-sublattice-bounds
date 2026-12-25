module

public import Mathlib

/-!
# Finite Ramsey numbers and rank-homogeneous sets

Mathlib has no finite Ramsey theorem for hypergraphs, so this file proves the instance needed
for the transfer from rank colourings to arbitrary colourings:

* `ramseyN s t` is an explicit pool size such that every 2-colouring `χ` of the `s`-subsets of a
  pool of at least that many points has a subset `T` of at least `t` points on which `χ` is
  constant (`ramsey_pool`).  The proof is the classical nested-pool argument: place points one at
  a time, each time keeping a sub-pool on which the colour of the sets through the new point is
  constant (`poolF`, `frames_exist`), then take `t` points with the same label (`ramsey_step`).
* `need j k` is a pool size such that every colouring of all finite subsets has a `k`-point subset
  on which the colour depends only on the size, for all sizes up to `j`
  (`select_rank_homogeneous`): iterate the Ramsey step over the sizes `1, …, j`.

The numbers are enormous but finite; the lower bound only needs their existence.
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

/-- `poolF f M m`: enough points to place `M` points one at a time, each time keeping a sub-pool
of at least the size `f` asks for, and still have `m` points left at the end. -/
def poolF (f : ℕ → ℕ) : ℕ → ℕ → ℕ
  | 0, m => m
  | M + 1, m => 1 + f (poolF f M m)

/-- The explicit Ramsey bound: every 2-colouring of the `s`-subsets of a pool of `ramseyN s t`
points has a `t`-point subset on which the colouring is constant. -/
def ramseyN : ℕ → ℕ → ℕ
  | 0, t => t
  | s + 1, t => poolF (ramseyN s) (2 * t - 1) 0

/-- The pool bound for a `k`-point set on which the colour depends only on the size (all sizes
`≤ j`). -/
def need : ℕ → ℕ → ℕ
  | 0, k => k
  | j + 1, k => ramseyN (j + 1) (need j k)

/-! ### Nested frames -/

/-- The points of a list of frames. -/
def pts {α : Type} [DecidableEq α] : List (α × Finset α × Bool) → Finset α
  | [] => ∅
  | f :: rest => insert f.1 (pts rest)

/-- The points of the frames of label `b`. -/
def ptsOf {α : Type} [DecidableEq α] (b : Bool) : List (α × Finset α × Bool) → Finset α
  | [] => ∅
  | f :: rest => if f.2.2 = b then insert f.1 (ptsOf b rest) else ptsOf b rest

/-- A list of frames `(x, P, σ)` is *nested* when each frame's point is outside its pool, the
colour of `Z ∪ {x}` is `σ` for every `s`-subset `Z` of its pool, and the later points lie in its
pool. -/
def Frames {α : Type} [DecidableEq α] (χ : Finset α → Bool) (s : ℕ) :
    List (α × Finset α × Bool) → Prop
  | [] => True
  | (x, P, σ) :: rest =>
      x ∉ P ∧ (∀ Z ∈ P.powersetCard s, χ (Z ∪ {x}) = σ) ∧ pts rest ⊆ P ∧ Frames χ s rest

theorem mem_pts_of_mem {α : Type} [DecidableEq α] :
    ∀ {L : List (α × Finset α × Bool)} {f : α × Finset α × Bool}, f ∈ L → f.1 ∈ pts L := by
  intro L
  induction L with
  | nil =>
    intro f hf
    simp at hf
  | cons f rest ih =>
    intro g hg
    rcases List.mem_cons.mp hg with rfl | hg
    · exact Finset.mem_insert_self _ (pts rest)
    · exact Finset.mem_insert_of_mem (ih hg)

theorem pts_card {α : Type} [DecidableEq α] {χ : Finset α → Bool} {s : ℕ} :
    ∀ {L : List (α × Finset α × Bool)}, Frames χ s L → (pts L).card = L.length := by
  intro L
  induction L with
  | nil =>
    intro _
    rfl
  | cons f rest ih =>
    intro hF
    obtain ⟨hx, -, hsub, hrest⟩ := hF
    rw [pts, Finset.card_insert_of_notMem]
    · rw [ih hrest]
      rfl
    · intro hmem
      exact hx (hsub hmem)

/-- In a nested frame list every point occurs once. -/
theorem Frames.point_unique {α : Type} [DecidableEq α] {χ : Finset α → Bool} {s : ℕ} :
    ∀ {L : List (α × Finset α × Bool)}, Frames χ s L →
      ∀ f ∈ L, ∀ g ∈ L, f.1 = g.1 → f = g := by
  intro L
  induction L with
  | nil =>
    intro _ f hf
    simp at hf
  | cons a rest ih =>
    intro hF f hf g hg heq
    obtain ⟨hx, -, hsub, hrest⟩ := hF
    rcases List.mem_cons.mp hf with hfa | hf
    · rcases List.mem_cons.mp hg with hga | hg
      · rw [hfa, hga]
      · have h1 : g.1 ∈ a.2.1 := hsub (mem_pts_of_mem hg)
        rw [hfa] at heq
        rw [← heq] at h1
        exact absurd h1 hx
    · rcases List.mem_cons.mp hg with hga | hg
      · have h1 : f.1 ∈ a.2.1 := hsub (mem_pts_of_mem hf)
        rw [hga] at heq
        rw [heq] at h1
        exact absurd h1 hx
      · exact ih hrest f hf g hg heq

theorem ptsOf_subset {α : Type} [DecidableEq α] (b : Bool) :
    ∀ L : List (α × Finset α × Bool), ptsOf b L ⊆ pts L := by
  intro L
  induction L with
  | nil => exact Finset.Subset.rfl
  | cons f rest ih =>
    by_cases h : f.2.2 = b
    · simp only [ptsOf, h, ↓reduceIte]
      exact Finset.insert_subset_insert _ ih
    · simp only [ptsOf, h, ↓reduceIte]
      exact ih.trans (Finset.subset_insert _ _)

theorem pts_split {α : Type} [DecidableEq α] :
    ∀ L : List (α × Finset α × Bool), pts L = ptsOf false L ∪ ptsOf true L := by
  intro L
  induction L with
  | nil => rfl
  | cons f rest ih =>
    ext x
    rw [pts, ptsOf, ptsOf, ih]
    cases hf : f.2.2 <;> simp

theorem mem_ptsOf {α : Type} [DecidableEq α] (b : Bool) :
    ∀ {L : List (α × Finset α × Bool)} {x : α}, x ∈ ptsOf b L → ∃ f ∈ L, f.1 = x ∧ f.2.2 = b := by
  intro L
  induction L with
  | nil =>
    intro x hx
    exact absurd hx (Finset.notMem_empty x)
  | cons f rest ih =>
    intro x hx
    rw [ptsOf] at hx
    by_cases h : f.2.2 = b
    · simp only [h, ↓reduceIte] at hx
      rcases Finset.mem_insert.mp hx with rfl | hx
      · exact ⟨f, List.mem_cons_self, rfl, h⟩
      · obtain ⟨g, hg, heq, hlab⟩ := ih hx
        exact ⟨g, List.mem_cons_of_mem _ hg, heq, hlab⟩
    · simp only [h, ↓reduceIte] at hx
      obtain ⟨g, hg, heq, hlab⟩ := ih hx
      exact ⟨g, List.mem_cons_of_mem _ hg, heq, hlab⟩

/-- **A set of `s + 1` points of one label is monochromatic.** -/
theorem frames_homogeneous {α : Type} [DecidableEq α] {χ : Finset α → Bool} {s : ℕ} (b : Bool) :
    ∀ {L : List (α × Finset α × Bool)}, Frames χ s L →
      ∀ Y : Finset α, Y ⊆ pts L → Y.card = s + 1 → (∀ f ∈ L, f.1 ∈ Y → f.2.2 = b) → χ Y = b := by
  intro L
  induction L with
  | nil =>
    intro _ Y hY hcard _
    have h0 : Y = ∅ :=
      Finset.eq_empty_iff_forall_notMem.mpr fun y hy => absurd (hY hy) (Finset.notMem_empty y)
    rw [h0, Finset.card_empty] at hcard
    exact absurd hcard (by omega)
  | cons f rest ih =>
    intro hF Y hY hcard hlab
    obtain ⟨hx, hhom, hsub, hrest⟩ := hF
    by_cases hmf : f.1 ∈ Y
    · have hb : f.2.2 = b := hlab f List.mem_cons_self hmf
      have h1 : Y.erase f.1 ⊆ f.2.1 := by
        intro y hy
        have hyY : y ∈ Y := Finset.mem_of_mem_erase hy
        have hys : y ∈ pts rest := by
          have h := hY hyY
          rw [pts] at h
          rcases Finset.mem_insert.mp h with rfl | h
          · exact absurd rfl (Finset.mem_erase.mp hy).1
          · exact h
        exact hsub hys
      have h2 : (Y.erase f.1).card = s := by
        rw [Finset.card_erase_of_mem hmf, hcard]
        rfl
      rw [← Finset.insert_erase hmf, ← hb, Finset.insert_eq, Finset.union_comm]
      exact hhom _ (Finset.mem_powersetCard.mpr ⟨h1, h2⟩)
    · have hYr : Y ⊆ pts rest := by
        intro y hy
        have h := hY hy
        rw [pts] at h
        rcases Finset.mem_insert.mp h with rfl | h
        · exact absurd hy hmf
        · exact h
      exact ih hrest Y hYr hcard (fun g hg hgY => hlab g (List.mem_cons_of_mem _ hg) hgY)

/-! ### Placing points -/

/-- **Placing `M` points.**  From a pool large enough for the `s`-uniform Ramsey bound at every
target, one can place `M` points with nested pools and keep `m` points at the end. -/
theorem frames_exist {α : Type} [DecidableEq α] (s : ℕ)
    (IH : ∀ (t : ℕ) (χ : Finset α → Bool) (Q : Finset α), ramseyN s t ≤ Q.card →
      ∃ T : Finset α, ∃ col : Bool, T ⊆ Q ∧ t ≤ T.card ∧ ∀ Y ∈ T.powersetCard s, χ Y = col) :
    ∀ (M m : ℕ) (χ : Finset α → Bool) (Q : Finset α),
      poolF (ramseyN s) M m ≤ Q.card →
      ∃ (L : List (α × Finset α × Bool)) (Qf : Finset α), Frames χ s L ∧ L.length = M ∧
        Qf ⊆ Q ∧ m ≤ Qf.card ∧ (∀ f ∈ L, f.2.1 ⊆ Q) ∧ pts L ⊆ Q := by
  intro M
  induction M with
  | zero =>
    intro m χ Q hQ
    exact ⟨[], Q, trivial, rfl, Finset.Subset.rfl, hQ,
      fun f hf => absurd hf (by simp), Finset.empty_subset _⟩
  | succ M ih =>
    intro m χ Q hQ
    have hpos : 0 < Q.card := by
      rw [poolF] at hQ
      omega
    obtain ⟨x, hx⟩ := Finset.card_pos.mp hpos
    have hcard : ramseyN s (poolF (ramseyN s) M m) ≤ (Q.erase x).card := by
      rw [Finset.card_erase_of_mem hx]
      rw [poolF] at hQ
      omega
    obtain ⟨P, σ, hPQ, hPcard, hPhom⟩ :=
      IH (poolF (ramseyN s) M m) (fun Z => χ (Z ∪ {x})) (Q.erase x) hcard
    obtain ⟨L', Qf, hL', hlen', hQfP, hm, hpool', hpts'⟩ := ih m χ P hPcard
    refine ⟨(x, P, σ) :: L', Qf, ?_, by rw [List.length_cons, hlen'],
      hQfP.trans (hPQ.trans (Finset.erase_subset x Q)), hm, ?_, ?_⟩
    · show x ∉ P ∧ (∀ Z ∈ P.powersetCard s, χ (Z ∪ {x}) = σ) ∧ pts L' ⊆ P ∧ Frames χ s L'
      exact ⟨fun hmem => (Finset.mem_erase.mp (hPQ hmem)).1 rfl, hPhom, hpts', hL'⟩
    · intro f hf
      rcases List.mem_cons.mp hf with rfl | hf
      · exact hPQ.trans (Finset.erase_subset x Q)
      · exact (hpool' f hf).trans (hPQ.trans (Finset.erase_subset x Q))
    · rw [pts]
      exact Finset.insert_subset_iff.mpr ⟨hx, hpts'.trans (hPQ.trans (Finset.erase_subset x Q))⟩

/-! ### The finite Ramsey theorem -/

/-- The last step of the Ramsey theorem: from a nested frame list, the points of one label give
the monochromatic set. -/
theorem ramsey_step {α : Type} [DecidableEq α] {χ : Finset α → Bool} {s t : ℕ} {Q' : Finset α}
    (L : List (α × Finset α × Bool)) (hF : Frames χ s L) (hpts : pts L ⊆ Q') (b : Bool)
    (h : t ≤ (ptsOf b L).card) :
    ∃ T : Finset α, ∃ col : Bool, T ⊆ Q' ∧ t ≤ T.card ∧
      ∀ Y ∈ T.powersetCard (s + 1), χ Y = col := by
  obtain ⟨T, hTsub, hTcard⟩ := Finset.exists_subset_card_eq h
  refine ⟨T, b, hTsub.trans ((ptsOf_subset b L).trans hpts), by rw [hTcard], ?_⟩
  intro Y hY
  obtain ⟨hYT, hYcard⟩ := Finset.mem_powersetCard.mp hY
  exact frames_homogeneous b hF Y ((hYT.trans hTsub).trans (ptsOf_subset b L)) hYcard
    (fun f hf hfT => by
      obtain ⟨g, hg, heq, hlab⟩ := mem_ptsOf b (hTsub (hYT hfT))
      have hfg : f = g := hF.point_unique f hf g hg heq.symm
      exact hfg ▸ hlab)

/-- **Finite Ramsey theorem (2 colours).**  For every 2-colouring `χ` of the finite subsets of
`α` and every pool `Q` of at least `ramseyN s t` points there are a `t`-point set `T ⊆ Q` and a
colour `col` with `χ Y = col` for every `s`-subset `Y` of `T`. -/
theorem ramsey_pool (α : Type) [DecidableEq α] : ∀ (s t : ℕ) (χ : Finset α → Bool) (Q : Finset α),
    ramseyN s t ≤ Q.card →
    ∃ T : Finset α, ∃ col : Bool, T ⊆ Q ∧ t ≤ T.card ∧ ∀ Y ∈ T.powersetCard s, χ Y = col := by
  intro s
  induction s with
  | zero =>
    intro t χ Q hQ
    have hn : t ≤ Q.card := by simpa [ramseyN] using hQ
    obtain ⟨T, hTQ, hTcard⟩ := Finset.exists_subset_card_eq hn
    refine ⟨T, χ ∅, hTQ, by rw [hTcard], fun Y hY => ?_⟩
    have hY0 : Y = ∅ := by simpa using hY
    rw [hY0]
  | succ s ih =>
    intro t χ Q hQ
    rw [ramseyN] at hQ
    obtain ⟨L, Qf, hF, hlen, -, -, -, hpts⟩ :=
      frames_exist s (fun t' χ' Q' hQ' => ih t' χ' Q' hQ') (2 * t - 1) 0 χ Q hQ
    have hle : (pts L).card ≤ (ptsOf false L).card + (ptsOf true L).card := by
      rw [pts_split L]
      exact Finset.card_union_le _ _
    have hptsL : (pts L).card = 2 * t - 1 := (pts_card hF).trans hlen
    have hpigeon : t ≤ (ptsOf false L).card ∨ t ≤ (ptsOf true L).card := by
      omega
    rcases hpigeon with h | h
    · exact ramsey_step L hF hpts false h
    · exact ramsey_step L hF hpts true h

/-! ### Rank-homogeneous sets -/

/-- **Homogeneous up to size `j`.**  From a pool of `need j k` points, a `k`-point subset on
which the colour of a set depends only on its size, for all sizes `≤ j`. -/
theorem homogeneous_le (α : Type) [DecidableEq α] : ∀ (j k : ℕ) (c : Finset α → Bool) (Q : Finset α),
    need j k ≤ Q.card →
    ∃ S : Finset α, S ⊆ Q ∧ S.card = k ∧
      ∀ Y ∈ S.powerset, ∀ Z ∈ S.powerset, Y.card = Z.card → Y.card ≤ j → c Y = c Z := by
  intro j
  induction j with
  | zero =>
    intro k c Q hQ
    have hn : k ≤ Q.card := by simpa [need] using hQ
    obtain ⟨S, hSQ, hScard⟩ := Finset.exists_subset_card_eq hn
    refine ⟨S, hSQ, hScard, fun Y hY Z hZ hcard hle => ?_⟩
    have hY0 : Y = ∅ := Finset.card_eq_zero.mp (Nat.le_zero.mp hle)
    have hZ0 : Z = ∅ := Finset.card_eq_zero.mp (by omega)
    rw [hY0, hZ0]
  | succ j ih =>
    intro k c Q hQ
    rw [need] at hQ
    obtain ⟨Q', col, hQ'Q, hQ'card, hhom⟩ := ramsey_pool α (j + 1) (need j k) c Q hQ
    obtain ⟨S, hSQ', hScard, hhom'⟩ := ih k c Q' hQ'card
    refine ⟨S, hSQ'.trans hQ'Q, hScard, fun Y hY Z hZ hcard hle => ?_⟩
    by_cases hj : Y.card = j + 1
    · have hYQ' : Y ∈ Q'.powersetCard (j + 1) :=
        Finset.mem_powersetCard.mpr ⟨(Finset.mem_powerset.mp hY).trans hSQ', hj⟩
      have hZQ' : Z ∈ Q'.powersetCard (j + 1) :=
        Finset.mem_powersetCard.mpr ⟨(Finset.mem_powerset.mp hZ).trans hSQ', hcard.symm.trans hj⟩
      rw [hhom Y hYQ', hhom Z hZQ']
    · exact hhom' Y hY Z hZ hcard (by omega)

/-- **Selection.**  From a pool of `need k k` points one can select `k` points on which the
colouring depends only on the size. -/
theorem select_rank_homogeneous (k : ℕ) (α : Type) [DecidableEq α]
    (c : Finset α → Bool) (Q : Finset α) (hQ : need k k ≤ Q.card) :
    ∃ S : Finset α, S ⊆ Q ∧ S.card = k ∧
      ∀ Y ∈ S.powerset, ∀ Z ∈ S.powerset, Y.card = Z.card → c Y = c Z := by
  obtain ⟨S, hSQ, hScard, hhom⟩ := homogeneous_le α k k c Q hQ
  refine ⟨S, hSQ, hScard, fun Y hY Z hZ hcard => ?_⟩
  exact hhom Y hY Z hZ hcard ((Finset.card_le_card (Finset.mem_powerset.mp hY)).trans hScard.le)

end Erdos1183
