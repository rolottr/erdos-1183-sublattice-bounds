module

public import Mathlib

/-!
# Challenge: Erdős Problem #1183 — union/intersection-closed families and the complete
maximal-antichain upper bound

[Erdős Problem #1183](https://www.erdosproblems.com/1183) asks to estimate `f(n)`, the largest
`m` such that every 2-colouring of the subsets of `{1, …, n}` has a monochromatic family of at
least `m` sets closed under unions and intersections (`IsMonochromatic`, `f`, copied word for word
from the pinned upstream file `FormalConjectures/ErdosProblems/1183.lean` of
`google-deepmind/formal-conjectures`, commit `064100a8918e62900d24066f9c66a6976d8366bb`).  The
upstream problem `erdos_1183.parts.i` is **open and not claimed**, and no theorem below restates
an upstream theorem.

This file imports `Mathlib` only.  It restates, word for word, every definition that occurs in a
theorem statement: union/intersection-closed families (`UIClosed`), the complete
maximal-antichain upper bound `UB` (cube-valid weight multisets, shifted size sets `TS`, the
one-sided functional `UBdir`, the fuelled recursion `UBfuel`), the exact extremal function `H`,
the arithmetic progression `ap`, the product family `prod2` with its cell-powerset building
blocks (`cellBase`, `cells`), the size set `td3` of the `d = 3` cluster, and the colouring
dictionary (`IsMonochromatic`, `f`, `sizeSet`, `rankColoring`, `ranks`); and it states the
theorems proved in `Solution.lean` (each left as a deliberate `sorry` hole here):

* `ub_main`: for every finite size set `T` and every finite union/intersection-closed family `F`
  with all member cardinalities in `T`, `|F| ≤ UB T` (Birkhoff's representation theorem at the
  set level; no chain-block assumption).
* `H_le_ub`, `ub_eq_two_pow`, `ub_ap`, `H_ap`: `H T ≤ UB T`, and exactness `= 2 ^ tmax T` on full
  cubes and `= 2 ^ n` on arithmetic progressions.
* `H_cube4`, `cut_single_false`, `subadditive_false`, `cut_band_false`: the exact value
  `H {0,1,2,3} = 8`, the failure of the naive top-element cut lemma, and the failure of
  subadditivity and of the band cut lemma for separated bands.
* `lemma_PF`, `lemma_PF_H`: the product-layer multi-scale lower bound (Lemma PF).
* `x2_doubling`: the `×2` doubling construction `9 * 2 ^ (L - 1) ≤ H (td3 L)`.
* `f_le_H_max`, `f_le_ranks`, `rank_family_attains`: the bridge from the upstream `f` to `H`.
-/
@[expose] public section

namespace Erdos1183

variable {α : Type*} [DecidableEq α]

def UIClosed (F : Finset (Finset α)) : Prop :=
  ∀ ⦃A : Finset α⦄, A ∈ F → ∀ ⦃B : Finset α⦄, B ∈ F → A ∪ B ∈ F ∧ A ∩ B ∈ F

def cands : ℕ → Finset (Multiset ℕ)
  | 0 => {0}
  | n + 1 =>
    insert 0 ((Finset.range (n + 1)).biUnion fun d => (cands (n - d)).image (Multiset.cons (d + 1)))

def tmax (T : Finset ℕ) : ℕ := T.sup id

def reflect (T : Finset ℕ) : Finset ℕ := T.image (fun t => tmax T - t)

def TS (T : Finset ℕ) (W S : Multiset ℕ) : Finset ℕ :=
  T.filter (fun s => s + W.sum ≤ tmax T ∧ ∀ S' ∈ S.powerset, s + S'.sum ∈ T)

def CubeValid (T : Finset ℕ) (W : Multiset ℕ) : Prop :=
  W ∈ cands (tmax T) ∧ W ≠ 0 ∧ W.sum ≤ tmax T ∧ ∀ S ∈ W.powerset, tmax T - S.sum ∈ T

instance (T : Finset ℕ) : DecidablePred (CubeValid T) := fun W =>
  inferInstanceAs (Decidable (W ∈ cands (tmax T) ∧ W ≠ 0 ∧ W.sum ≤ tmax T ∧
    ∀ S ∈ W.powerset, tmax T - S.sum ∈ T))

def cubeValid (T : Finset ℕ) : Finset (Multiset ℕ) :=
  (cands (tmax T)).filter (CubeValid T)

def UBdir (ub : Finset ℕ → ℕ) (T : Finset ℕ) : ℕ :=
  (cubeValid T).fold max 0 fun W =>
    1 + ((W.powerset.filter fun S => S ≠ W).map fun S => ub (TS T W S)).sum

def UBfuel : ℕ → Finset ℕ → ℕ
  | 0, T => T.card
  | n + 1, T =>
    if T.card ≤ 1 then T.card
    else min (UBdir (UBfuel n) T) (UBdir (UBfuel n) (reflect T))

def UB (T : Finset ℕ) : ℕ := UBfuel (T.card + 1) T

open scoped Classical in
noncomputable def H (T : Finset ℕ) : ℕ :=
  Nat.findGreatest
    (fun n => ∃ G : Finset (Finset ℕ), UIClosed G ∧ (∀ A ∈ G, A.card ∈ T) ∧ G.card = n)
    (2 ^ (2 ^ (tmax T + 1)))

noncomputable def ap (a d n : ℕ) : Finset ℕ :=
  Finset.image (fun k => a + k * d) (Finset.range (n + 1))

noncomputable def cellBase (a n d : ℕ) : Finset (Fin a ⊕ (Fin n × Fin d)) :=
  (Finset.univ : Finset (Fin a)).map Function.Embedding.inl

noncomputable def cells (a n d : ℕ) (S : Finset (Fin n)) : Finset (Fin a ⊕ (Fin n × Fin d)) :=
  (S ×ˢ (Finset.univ : Finset (Fin d))).map
    (Function.Embedding.inr : Fin n × Fin d ↪ Fin a ⊕ (Fin n × Fin d))

def prod2.{uα, uγ} {α : Type uα} {γ : Type uγ} [DecidableEq α] [DecidableEq γ]
    (F : Finset (Finset α)) (G : Finset (Finset γ)) : Finset (Finset (α ⊕ γ)) :=
  (F ×ˢ G).image fun p =>
    p.1.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪ p.2.map (Function.Embedding.inr : γ ↪ α ⊕ γ)

def td3 (L : ℕ) : Finset ℕ :=
  (Finset.range (L + 3)).image (fun j => 11 * j) ∪
    ({18, 20, 21, 26} : Finset ℕ).biUnion fun off =>
      (Finset.range L).image fun j => off + 11 * j

namespace Upstream

def IsMonochromatic {n : ℕ} (c : Finset (Fin n) → Bool) (ℱ : Finset (Finset (Fin n))) : Prop :=
  ∃ b : Bool, ∀ A ∈ ℱ, c A = b

noncomputable def f (n : ℕ) : ℕ :=
  sSup {m : ℕ | ∀ c : Finset (Fin n) → Bool, ∃ ℱ : Finset (Finset (Fin n)),
    m ≤ ℱ.card ∧ IsMonochromatic c ℱ ∧ IsSublattice (ℱ : Set (Finset (Fin n)))}

def sizeSet {n : ℕ} (c : Finset (Fin n) → Bool) (b : Bool) : Finset ℕ :=
  ((Finset.univ : Finset (Finset (Fin n))).filter fun A => c A = b).image Finset.card

def rankColoring {n : ℕ} (w : Fin (n + 1) → Bool) : Finset (Fin n) → Bool :=
  fun A => if h : A.card < n + 1 then w ⟨A.card, h⟩ else false

def ranks {n : ℕ} (w : Fin (n + 1) → Bool) (b : Bool) : Finset ℕ :=
  ((Finset.univ : Finset (Fin (n + 1))).filter fun k => w k = b).image Fin.val

end Upstream

section
open Filter Asymptotics

/-- complete maximal-antichain upper bound `|F| ≤ UB T` (proved in `Solution.lean` from `ub_main_thm`). -/

theorem ub_main (T : Finset ℕ) (F : Finset (Finset ℕ)) (hF : UIClosed F)
    (hs : ∀ A ∈ F, A.card ∈ T) : F.card ≤ UB T := by
  sorry

/-- the exact extremal function is bounded by the recurrence `H T ≤ UB T` (proved in `Solution.lean` from `H_le_ub_thm`). -/

theorem H_le_ub (T : Finset ℕ) : H T ≤ UB T := by
  sorry

/-- exactness on full cubes `UB T = 2 ^ tmax T` (proved in `Solution.lean` from `ub_eq_two_pow_thm`). -/

theorem ub_eq_two_pow {T : Finset ℕ} (hT : T.Nonempty) (hmem : ∀ k ≤ tmax T, k ∈ T) :
    UB T = 2 ^ tmax T := by
  sorry

/-- exactness on arithmetic progressions `UB (ap a d n) = 2 ^ n` (proved in `Solution.lean` from `ub_ap_thm`). -/

theorem ub_ap (a d n : ℕ) (hd : 0 < d) : UB (ap a d n) = 2 ^ n := by
  sorry

/-- the cell-powerset lower bound `H (ap a d n) = 2 ^ n` (proved in `Solution.lean` from `H_ap_thm`). -/

theorem H_ap (a d n : ℕ) (hd : 0 < d) : H (ap a d n) = 2 ^ n := by
  sorry

/-- the exact value `H {0,1,2,3} = 8` (proved in `Solution.lean` from `H_cube4_thm`). -/

theorem H_cube4 : H {0, 1, 2, 3} = 8 := by
  sorry

/-- failure of the naive top-element cut lemma `H T ≤ 1 + H {s ∈ T | s < tmax T}` (proved in `Solution.lean` from `cut_single_false_thm`). -/

theorem cut_single_false :
    ¬ ∀ (T : Finset ℕ), T.Nonempty → H T ≤ 1 + H (T.filter (fun s => s < tmax T)) := by
  sorry

/-- failure of subadditivity of `H` over separated bands (proved in `Solution.lean` from `subadditive_false_thm`). -/

theorem subadditive_false :
    ¬ ∀ (A B : Finset ℕ) (hA : A.Nonempty) (hB : B.Nonempty), A.max' hA < B.min' hB →
      H (A ∪ B) ≤ H A + H B := by
  sorry

/-- failure of the band cut lemma for separated bands (proved in `Solution.lean` from `cut_band_false_thm`). -/

theorem cut_band_false :
    ¬ ∀ (A B : Finset ℕ) (hA : A.Nonempty) (hB : B.Nonempty), A.max' hA < B.min' hB →
      H (A ∪ B) ≤ H (A ∪ {B.min' hB}) + H ({A.max' hA} ∪ B) - 1 := by
  sorry

/-- Lemma PF: the product-layer family is closed, has sizes in `T` and `2 ^ c₀ * |TAIL|` members (proved in `Solution.lean` from `lemma_PF_thm`). -/

theorem lemma_PF.{uβ} {β : Type uβ} [DecidableEq β] {T : Finset ℕ} {s q c0 : ℕ}
    {TAIL : Finset (Finset β)}
    (hTAIL : UIClosed TAIL) (hq : 0 < q)
    (hshift : ∀ τ ∈ TAIL, ∃ t, τ.card = t ∧ ∀ a ≤ c0, s + t + q * a ∈ T) :
    UIClosed (prod2 ((Finset.univ : Finset (Fin c0)).powerset.image
        (fun S => cellBase s c0 q ∪ cells s c0 q S)) TAIL) ∧
      (∀ X ∈ prod2 ((Finset.univ : Finset (Fin c0)).powerset.image
        (fun S => cellBase s c0 q ∪ cells s c0 q S)) TAIL, X.card ∈ T) ∧
      (prod2 ((Finset.univ : Finset (Fin c0)).powerset.image
        (fun S => cellBase s c0 q ∪ cells s c0 q S)) TAIL).card = 2 ^ c0 * TAIL.card := by
  sorry

/-- the product-layer lower bound `2 ^ c₀ * |TAIL| ≤ H T` (proved in `Solution.lean` from `lemma_PF_H_thm`). -/

theorem lemma_PF_H.{uβ} {β : Type uβ} [DecidableEq β] {T : Finset ℕ} {s q c0 : ℕ}
    {TAIL : Finset (Finset β)}
    (hTAIL : UIClosed TAIL) (hq : 0 < q)
    (hshift : ∀ τ ∈ TAIL, ∃ t, τ.card = t ∧ ∀ a ≤ c0, s + t + q * a ∈ T) :
    2 ^ c0 * TAIL.card ≤ H T := by
  sorry

/-- the `×2` doubling bound `9 * 2 ^ (L - 1) ≤ H (td3 L)` (proved in `Solution.lean` from `x2_doubling_thm`). -/

theorem x2_doubling (L : ℕ) (hL : 2 ≤ L) : 9 * 2 ^ (L - 1) ≤ H (td3 L) := by
  sorry

end

section
namespace Upstream
open Filter Asymptotics

/-- bridge to the upstream `f`: `f n ≤ max (H (sizeSet c false)) (H (sizeSet c true))` (proved in `Solution.lean` from `f_le_H_max_thm`). -/

theorem f_le_H_max {n : ℕ} (c : Finset (Fin n) → Bool) :
    f n ≤ max (H (sizeSet c false)) (H (sizeSet c true)) := by
  sorry

/-- the rank-colouring reduction `f n ≤ max (H (ranks w false)) (H (ranks w true))` (proved in `Solution.lean` from `f_le_ranks_thm`). -/

theorem f_le_ranks {n : ℕ} (w : Fin (n + 1) → Bool) :
    f n ≤ max (H (ranks w false)) (H (ranks w true)) := by
  sorry

/-- for a rank colouring the maximal monochromatic closed family of colour `b` has `H (ranks w b)` members (proved in `Solution.lean` from `rank_family_attains_thm`). -/

theorem rank_family_attains {n : ℕ} (w : Fin (n + 1) → Bool) (b : Bool) :
    ∃ ℱ : Finset (Finset (Fin n)),
      (∀ A ∈ ℱ, rankColoring w A = b) ∧
      IsMonochromatic (rankColoring w) ℱ ∧ IsSublattice ((ℱ : Set (Finset (Fin n)))) ∧
        ℱ.card = H (ranks w b) := by
  sorry

end Upstream

end

end Erdos1183
