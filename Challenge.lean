module

public import Mathlib

/-!
# Challenge: Erdős Problem #1183 — union/intersection-closed families: the upper bounds for `H` and the
uniform lower bound for `f`

[Erdős Problem #1183](https://www.erdosproblems.com/1183) asks to estimate `f(n)`, the largest
`m` such that every 2-colouring of the subsets of `{1, …, n}` has a monochromatic family of at
least `m` sets closed under unions and intersections (`IsMonochromatic`, `f`, copied word for word
from the pinned upstream file `FormalConjectures/ErdosProblems/1183.lean` of
`google-deepmind/formal-conjectures`, commit `064100a8918e62900d24066f9c66a6976d8366bb`).  The
upstream problem `erdos_1183.parts.i` is **open and not claimed**, and no theorem below restates
an upstream theorem.

This file imports `Mathlib` only.  It restates, word for word, every definition that occurs in a
theorem statement, and it states the theorems proved in `Solution.lean` (each left as a
deliberate `sorry` hole here).  The restated definitions are:

* union/intersection-closed families (`UIClosed`);
* the complete maximal-antichain upper bound `UB` (cube-valid weight multisets `cands`,
  `CubeValid`, `cubeValid`, shifted size sets `TS`, the one-sided functional `UBdir`, the fuelled
  recursion `UBfuel`);
* the exact extremal function `H`, the arithmetic progression `ap`, the product family `prod2`
  with its cell-powerset building blocks (`cellBase`, `cells`), and the size set `td3` of the
  `d = 3` cluster;
* the prefix-tree certificate: the three recipes (`Recipe`), the size shadow (`lowMask`, `bitOf`,
  `popc`, `sizeN`), the tree `Cert` with its `depth`, the colour exchange `mirror` and the
  kernel-checked test `ok`;
* the pool bounds of the finite Ramsey argument (`poolF`, `ramseyN`, `need`);
* the colouring dictionary (`IsMonochromatic`, `f`, `sizeSet`, `rankColoring`, `ranks`).

The theorems:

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
* `cert_exists`: a passing prefix-tree certificate of depth at most 62 at the paired ratio
  `611 / 500`; every binary rank word has a prefix whose two colour classes carry explicit closed
  families with a certified paired size of at least `611 / 500` per letter.
* `f_le_H_max`, `f_le_ranks`, `rank_family_attains`: the bridge from the upstream `f` to `H`.
* `f_lower_bound`, `f_lower_bound_real`, `f_lower_bound_beats_53_88`: the uniform lower bound
  `611 * n ≤ 1000 * f n + 611 * need 62 62` for every `n`, i.e.
  `f(n) ≥ 611n/1000 − 611 * need 62 62 / 1000`, over the naturals and over the reals, and in
  the form `53n/88 − O(1)` of the published bound.

`lowMask` and `ok` write the power of two as `Nat.pow 2 …` rather than with the `^` notation:
this file has `Mathlib` imported and the module that declares them imports `Std` only, and the
two environments resolve `^` on `Nat` to different (equivalent) instances; `lake comparator`
requires every restated definition to be the same term on both sides.
-/
@[expose] public section

namespace Erdos1183

section
variable {α : Type*} [DecidableEq α]

/-- A finite family of finite sets closed under pairwise union and intersection. -/
def UIClosed (F : Finset (Finset α)) : Prop :=
  ∀ ⦃A : Finset α⦄, A ∈ F → ∀ ⦃B : Finset α⦄, B ∈ F → A ∪ B ∈ F ∧ A ∩ B ∈ F

/-- All multisets of positive integers whose sum is at most `n` (the empty multiset included). -/
def cands : ℕ → Finset (Multiset ℕ)
  | 0 => {0}
  | n + 1 =>
    insert 0 ((Finset.range (n + 1)).biUnion fun d => (cands (n - d)).image (Multiset.cons (d + 1)))

/-- The maximum of `T` (zero for the empty set). -/
def tmax (T : Finset ℕ) : ℕ := T.sup id

/-- The reflection of `T` about its maximum. -/
def reflect (T : Finset ℕ) : Finset ℕ := T.image (fun t => tmax T - t)

/-- The shifted size set: sizes `s` such that `s + ∑ W ≤ tmax` and all shifts `s + ∑ S'`
(`S'` a sub-multiset of `S`) stay in `T`. -/
def TS (T : Finset ℕ) (W S : Multiset ℕ) : Finset ℕ :=
  T.filter (fun s => s + W.sum ≤ tmax T ∧ ∀ S' ∈ S.powerset, s + S'.sum ∈ T)

/-- **Cube validity.** -/
def CubeValid (T : Finset ℕ) (W : Multiset ℕ) : Prop :=
  W ∈ cands (tmax T) ∧ W ≠ 0 ∧ W.sum ≤ tmax T ∧ ∀ S ∈ W.powerset, tmax T - S.sum ∈ T

/-- Cube validity is decidable. -/
instance (T : Finset ℕ) : DecidablePred (CubeValid T) := fun W =>
  inferInstanceAs (Decidable (W ∈ cands (tmax T) ∧ W ≠ 0 ∧ W.sum ≤ tmax T ∧
    ∀ S ∈ W.powerset, tmax T - S.sum ∈ T))

/-- The cube-valid weight multisets for `T`. -/
def cubeValid (T : Finset ℕ) : Finset (Multiset ℕ) :=
  (cands (tmax T)).filter (CubeValid T)

/-- The one-sided bound functional: over all cube-valid weight multisets `W` of `T`, the maximum of `1` plus the sum of `ub (TS T W S)` over the proper sub-multisets `S` of `W`. -/
def UBdir (ub : Finset ℕ → ℕ) (T : Finset ℕ) : ℕ :=
  (cubeValid T).fold max 0 fun W =>
    1 + ((W.powerset.filter fun S => S ≠ W).map fun S => ub (TS T W S)).sum

/-- `UB` with fuel `n`: `T.card` once the fuel is gone or `T` has at most one element, otherwise the minimum of the one-sided functional at `T` and at the reflection of `T`, both taken over the bound with fuel `n`. -/
def UBfuel : ℕ → Finset ℕ → ℕ
  | 0, T => T.card
  | n + 1, T =>
    if T.card ≤ 1 then T.card
    else min (UBdir (UBfuel n) T) (UBdir (UBfuel n) (reflect T))

/-- The complete maximal-antichain upper bound `UB T = UBfuel (|T| + 1) T`: `ub_main` proves `|F| ≤ UB T` for every union/intersection-closed family `F` whose member sizes all lie in `T`. -/
def UB (T : Finset ℕ) : ℕ := UBfuel (T.card + 1) T

open scoped Classical in
/-- `H T`: the largest size of a union/intersection-closed family of sets of naturals whose
member cardinalities all lie in `T`. -/
noncomputable def H (T : Finset ℕ) : ℕ :=
  Nat.findGreatest
    (fun n => ∃ G : Finset (Finset ℕ), UIClosed G ∧ (∀ A ∈ G, A.card ∈ T) ∧ G.card = n)
    (2 ^ (2 ^ (tmax T + 1)))

/-- The arithmetic progression `{a, a + d, …, a + n d}`. -/
noncomputable def ap (a d n : ℕ) : Finset ℕ :=
  Finset.image (fun k => a + k * d) (Finset.range (n + 1))

/-- The base set of the cell-powerset family: the first `a` points of `Fin a ⊕ (Fin n × Fin d)`. -/
noncomputable def cellBase (a n d : ℕ) : Finset (Fin a ⊕ (Fin n × Fin d)) :=
  (Finset.univ : Finset (Fin a)).map Function.Embedding.inl

/-- The cells above the rows `S`: the points of `Fin n × Fin d` whose row lies in `S`; with `cellBase` they form the cell-powerset family, a base set of size `a` together with any set of at most `n` cells of size `d`. -/
noncomputable def cells (a n d : ℕ) (S : Finset (Fin n)) : Finset (Fin a ⊕ (Fin n × Fin d)) :=
  (S ×ˢ (Finset.univ : Finset (Fin d))).map
    (Function.Embedding.inr : Fin n × Fin d ↪ Fin a ⊕ (Fin n × Fin d))

/-- The product family `{A ⊔ B | A ∈ F, B ∈ G}` over `α ⊕ γ`. -/
def prod2.{uα, uγ} {α : Type uα} {γ : Type uγ} [DecidableEq α] [DecidableEq γ]
    (F : Finset (Finset α)) (G : Finset (Finset γ)) : Finset (Finset (α ⊕ γ)) :=
  (F ×ˢ G).image fun p =>
    p.1.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪ p.2.map (Function.Embedding.inr : γ ↪ α ⊕ γ)

/-- The size set of the `d = 3` cluster of length `L`: the multiples `11 j` for `j < L + 3`, together with `off + 11 j` for `j < L` and `off` one of `18`, `20`, `21`, `26`. -/
def td3 (L : ℕ) : Finset ℕ :=
  (Finset.range (L + 3)).image (fun j => 11 * j) ∪
    ({18, 20, 21, 26} : Finset ℕ).biUnion fun off =>
      (Finset.range L).image fun j => off + 11 * j

/-- The three constructions of a single-colour family from a rank mask: `chain` (the chain of the ranks of the mask), `join j left right` (the family of `left` on the ranks below `j + 1`, with the family of `right` on the ranks from `j` upwards glued on top of it) and `double d base` (the family of `base` on the ranks `t` for which `t + d` is a rank as well). -/
inductive Recipe where
  | chain : Recipe
  | join (j : Nat) (left right : Recipe) : Recipe
  | double (d : Nat) (base : Recipe) : Recipe

/-- The lower `j + 1` bits, that is `2 ^ (j + 1) - 1` (written with `Nat.pow`; see the end of the module documentation). -/
def lowMask (j : Nat) : Nat := Nat.pow 2 (j + 1) - 1

/-- The bit at position `i`, as the digit `0` or `1`. -/
def bitOf (z i : Nat) : Nat := (z >>> i) % 2

/-- The number of ranks of the mask, as a fixed 64-term sum (no recursion on a literal). -/
def popc (z : Nat) : Nat :=
  bitOf z 0 + bitOf z 1 + bitOf z 2 + bitOf z 3 + bitOf z 4 + bitOf z 5 + bitOf z 6 + bitOf z 7 +
  bitOf z 8 + bitOf z 9 + bitOf z 10 + bitOf z 11 + bitOf z 12 + bitOf z 13 + bitOf z 14 +
  bitOf z 15 + bitOf z 16 + bitOf z 17 + bitOf z 18 + bitOf z 19 + bitOf z 20 + bitOf z 21 +
  bitOf z 22 + bitOf z 23 + bitOf z 24 + bitOf z 25 + bitOf z 26 + bitOf z 27 + bitOf z 28 +
  bitOf z 29 + bitOf z 30 + bitOf z 31 + bitOf z 32 + bitOf z 33 + bitOf z 34 + bitOf z 35 +
  bitOf z 36 + bitOf z 37 + bitOf z 38 + bitOf z 39 + bitOf z 40 + bitOf z 41 + bitOf z 42 +
  bitOf z 43 + bitOf z 44 + bitOf z 45 + bitOf z 46 + bitOf z 47 + bitOf z 48 + bitOf z 49 +
  bitOf z 50 + bitOf z 51 + bitOf z 52 + bitOf z 53 + bitOf z 54 + bitOf z 55 + bitOf z 56 +
  bitOf z 57 + bitOf z 58 + bitOf z 59 + bitOf z 60 + bitOf z 61 + bitOf z 62 + bitOf z 63

/-- The Nat-valued shadow of the size of a recipe on a rank mask, used by the kernel-checked certificate test: `popc z` for `chain`; for `join j l r` the size of `l` on the ranks below `j + 1` plus the size of `r` on the ranks from `j` upwards, minus their one common member; for `double d b` twice the size of `b` on the ranks `t` with `t + d` also a rank (once, if `d = 0`). -/
def sizeN : Recipe → Nat → Nat
  | .chain, z => popc z
  | .join j l r, z => sizeN l (z &&& lowMask j) + (sizeN r (z >>> j) - 1)
  | .double d b, z => if d = 0 then sizeN b (z &&& (z >>> d)) else 2 * sizeN b (z &&& (z >>> d))

/-- A prefix-tree certificate for the rank words. -/
inductive Cert where
  | leaf (r0 r1 : Recipe) : Cert
  | node (c0 c1 : Cert) : Cert

/-- Tree height (longest root-to-leaf path length in edges); for a half-tree `c` placed below the
root in `Cert.node c (mirror c)`, the longest word length at a leaf is `depth c + 1`. -/
def depth : Cert → Nat
  | .leaf _ _ => 0
  | .node a b => 1 + max (depth a) (depth b)

/-- Colour exchange: swap the two letters at every node and the two recipes at every leaf. -/
def mirror : Cert → Cert
  | .leaf a b => .leaf b a
  | .node x y => .node (mirror y) (mirror x)

/-- The kernel-checked test of a certificate tree at a node of word length `n` with the rank masks `z0`, `z1` of the prefix reached: a leaf carrying the recipes `r0`, `r1` passes when `n` is at least `2` and `500 * (sizeN r0 z0 + sizeN r1 z1) ≥ 611 * n`, the certified paired size of the two colour classes is at least `611 / 500` per letter; a node passes when both of its children pass.  Bit `i` of a mask is set iff rank `i` has the letter's colour, and the new rank `n` is recorded by adding `2 ^ n` (written `Nat.pow 2 n`; see the end of the module documentation). -/
def ok : Nat → Nat → Nat → Cert → Bool
  | n, z0, z1, .leaf r0 r1 => decide (2 ≤ n) && decide (500 * (sizeN r0 z0 + sizeN r1 z1) ≥ 611 * n)
  | n, z0, z1, .node c0 c1 =>
      ok (n + 1) (z0 + Nat.pow 2 n) z1 c0 && ok (n + 1) z0 (z1 + Nat.pow 2 n) c1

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

end

namespace Upstream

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

/-- The sizes of the colour-`b` subsets under `c`. -/
def sizeSet {n : ℕ} (c : Finset (Fin n) → Bool) (b : Bool) : Finset ℕ :=
  ((Finset.univ : Finset (Finset (Fin n))).filter fun A => c A = b).image Finset.card

/-- The rank colouring of a binary word `w` of length `n + 1`: `A` gets colour `w |A|`. -/
def rankColoring {n : ℕ} (w : Fin (n + 1) → Bool) : Finset (Fin n) → Bool :=
  fun A => if h : A.card < n + 1 then w ⟨A.card, h⟩ else false

/-- The ranks (positions) of colour `b` in the word `w`. -/
def ranks {n : ℕ} (w : Fin (n + 1) → Bool) (b : Bool) : Finset ℕ :=
  ((Finset.univ : Finset (Fin (n + 1))).filter fun k => w k = b).image Fin.val

end Upstream

section
open scoped Classical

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
open Recipe Cert

/-- a passing prefix-tree certificate of depth at most 62 at the paired ratio 611 / 500 (its chunks are checked by the kernel) (proved in `Solution.lean` from `cert_exists_thm`). -/

theorem cert_exists :
    ∃ c : Cert, ok 0 0 0 (Cert.node c (mirror c)) = true ∧ depth c ≤ 62 := by
  sorry

end

namespace Upstream

section
open Filter Asymptotics
open scoped Classical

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

end

section
open scoped Classical

/-- the uniform lower bound `611 * n ≤ 1000 * f n + 611 * need 62 62`, i.e. `f n ≥ 611n/1000 - 611 * need 62 62 / 1000` (proved in `Solution.lean` from `f_lower_bound_thm`). -/

theorem f_lower_bound (n : ℕ) : 611 * n ≤ 1000 * f n + 611 * need 62 62 := by
  sorry

/-- the uniform lower bound over the reals (proved in `Solution.lean` from `f_lower_bound_real_thm`). -/

theorem f_lower_bound_real (n : ℕ) :
    (611 / 1000 : ℝ) * n - (611 / 1000) * ((need 62 62 : ℕ) : ℝ) ≤ (f n : ℝ) := by
  sorry

/-- the bound in the form `53n/88 - O(1)`: the coefficient 53/88 of the published bound is smaller than 611/1000 (proved in `Solution.lean` from `f_lower_bound_beats_53_88_thm`). -/

theorem f_lower_bound_beats_53_88 (n : ℕ) :
    (53 / 88 : ℝ) * n - (611 / 1000 : ℝ) * ((need 62 62 : ℕ) : ℝ) ≤ (f n : ℝ) := by
  sorry

end

end Upstream

end Erdos1183
