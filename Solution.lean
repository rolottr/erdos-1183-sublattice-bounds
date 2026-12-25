module

public import Erdos1183

/-!
# Solution: Erdős Problem #1183 — union/intersection-closed families: the upper bounds for `H` and the
uniform lower bound for `f`

Proves every theorem stated in `Challenge.lean` by delegating to its `_thm` backing theorem in the
`Erdos1183` modules, over the definitions restated in `Challenge.lean`.

There is no `sorry`, `admit`, or `native_decide` in this file or in any module it imports, and
every theorem depends at most on the three standard axioms `propext`, `Classical.choice`, and
`Quot.sound`.  `Erdos1183/Upstream.lean` copies the upstream definitions `IsMonochromatic`, `f`
and `F` word for word from the pinned upstream file (a text comparison made by
`scripts/check_statements.py`, not a kernel check); no theorem restates an upstream theorem.  The
upstream problem `erdos_1183.parts.i` (estimating `f(n)`) remains open and is not claimed here.
-/
@[expose] public section

namespace Erdos1183

section
open scoped Classical

/-- Proved from `ub_main_thm` (`Erdos1183/Main.lean`). -/

theorem ub_main (T : Finset ℕ) (F : Finset (Finset ℕ)) (hF : UIClosed F)
    (hs : ∀ A ∈ F, A.card ∈ T) : F.card ≤ UB T :=
  ub_main_thm T F hF hs

/-- Proved from `H_le_ub_thm` (`Erdos1183/Extremal.lean`). -/

theorem H_le_ub (T : Finset ℕ) : H T ≤ UB T :=
  H_le_ub_thm T

/-- Proved from `ub_eq_two_pow_thm` (`Erdos1183/Extremal.lean`). -/

theorem ub_eq_two_pow {T : Finset ℕ} (hT : T.Nonempty) (hmem : ∀ k ≤ tmax T, k ∈ T) :
    UB T = 2 ^ tmax T :=
  ub_eq_two_pow_thm hT hmem

/-- Proved from `ub_ap_thm` (`Erdos1183/Extremal.lean`). -/

theorem ub_ap (a d n : ℕ) (hd : 0 < d) : UB (ap a d n) = 2 ^ n :=
  ub_ap_thm a d n hd

/-- Proved from `H_ap_thm` (`Erdos1183/Extremal.lean`). -/

theorem H_ap (a d n : ℕ) (hd : 0 < d) : H (ap a d n) = 2 ^ n :=
  H_ap_thm a d n hd

/-- Proved from `H_cube4_thm` (`Erdos1183/Cut.lean`). -/

theorem H_cube4 : H {0, 1, 2, 3} = 8 :=
  H_cube4_thm

/-- Proved from `cut_single_false_thm` (`Erdos1183/Cut.lean`). -/

theorem cut_single_false :
    ¬ ∀ (T : Finset ℕ), T.Nonempty → H T ≤ 1 + H (T.filter (fun s => s < tmax T)) :=
  cut_single_false_thm

/-- Proved from `subadditive_false_thm` (`Erdos1183/Cut.lean`). -/

theorem subadditive_false :
    ¬ ∀ (A B : Finset ℕ) (hA : A.Nonempty) (hB : B.Nonempty), A.max' hA < B.min' hB →
      H (A ∪ B) ≤ H A + H B :=
  subadditive_false_thm

/-- Proved from `cut_band_false_thm` (`Erdos1183/Cut.lean`). -/

theorem cut_band_false :
    ¬ ∀ (A B : Finset ℕ) (hA : A.Nonempty) (hB : B.Nonempty), A.max' hA < B.min' hB →
      H (A ∪ B) ≤ H (A ∪ {B.min' hB}) + H ({A.max' hA} ∪ B) - 1 :=
  cut_band_false_thm

/-- Proved from `lemma_PF_thm` (`Erdos1183/Product.lean`). -/

theorem lemma_PF.{uβ} {β : Type uβ} [DecidableEq β] {T : Finset ℕ} {s q c0 : ℕ}
    {TAIL : Finset (Finset β)}
    (hTAIL : UIClosed TAIL) (hq : 0 < q)
    (hshift : ∀ τ ∈ TAIL, ∃ t, τ.card = t ∧ ∀ a ≤ c0, s + t + q * a ∈ T) :
    UIClosed (prod2 ((Finset.univ : Finset (Fin c0)).powerset.image
        (fun S => cellBase s c0 q ∪ cells s c0 q S)) TAIL) ∧
      (∀ X ∈ prod2 ((Finset.univ : Finset (Fin c0)).powerset.image
        (fun S => cellBase s c0 q ∪ cells s c0 q S)) TAIL, X.card ∈ T) ∧
      (prod2 ((Finset.univ : Finset (Fin c0)).powerset.image
        (fun S => cellBase s c0 q ∪ cells s c0 q S)) TAIL).card = 2 ^ c0 * TAIL.card :=
  lemma_PF_thm hTAIL hq hshift

/-- Proved from `lemma_PF_H_thm` (`Erdos1183/Product.lean`). -/

theorem lemma_PF_H.{uβ} {β : Type uβ} [DecidableEq β] {T : Finset ℕ} {s q c0 : ℕ}
    {TAIL : Finset (Finset β)}
    (hTAIL : UIClosed TAIL) (hq : 0 < q)
    (hshift : ∀ τ ∈ TAIL, ∃ t, τ.card = t ∧ ∀ a ≤ c0, s + t + q * a ∈ T) :
    2 ^ c0 * TAIL.card ≤ H T :=
  lemma_PF_H_thm hTAIL hq hshift

/-- Proved from `x2_doubling_thm` (`Erdos1183/Doubling.lean`). -/

theorem x2_doubling (L : ℕ) (hL : 2 ≤ L) : 9 * 2 ^ (L - 1) ≤ H (td3 L) :=
  x2_doubling_thm L hL

end

section
open Recipe Cert

/-- Proved from `cert_exists_thm` (`Erdos1183/Certificate.lean`). -/

theorem cert_exists :
    ∃ c : Cert, ok 0 0 0 (Cert.node c (mirror c)) = true ∧ depth c ≤ 62 :=
  cert_exists_thm

end

namespace Upstream

section
open Filter Asymptotics
open scoped Classical

/-- Proved from `f_le_H_max_thm` (`Erdos1183/Upstream.lean`). -/

theorem f_le_H_max {n : ℕ} (c : Finset (Fin n) → Bool) :
    f n ≤ max (H (sizeSet c false)) (H (sizeSet c true)) :=
  f_le_H_max_thm c

/-- Proved from `f_le_ranks_thm` (`Erdos1183/Upstream.lean`). -/

theorem f_le_ranks {n : ℕ} (w : Fin (n + 1) → Bool) :
    f n ≤ max (H (ranks w false)) (H (ranks w true)) :=
  f_le_ranks_thm w

/-- Proved from `rank_family_attains_thm` (`Erdos1183/Upstream.lean`). -/

theorem rank_family_attains {n : ℕ} (w : Fin (n + 1) → Bool) (b : Bool) :
    ∃ ℱ : Finset (Finset (Fin n)),
      (∀ A ∈ ℱ, rankColoring w A = b) ∧
      IsMonochromatic (rankColoring w) ℱ ∧ IsSublattice ((ℱ : Set (Finset (Fin n)))) ∧
        ℱ.card = H (ranks w b) :=
  rank_family_attains_thm w b

end

section
open scoped Classical

/-- Proved from `f_lower_bound_thm` (`Erdos1183/LowerBoundCert.lean`). -/

theorem f_lower_bound (n : ℕ) : 611 * n ≤ 1000 * f n + 611 * need 62 62 :=
  f_lower_bound_thm n

/-- Proved from `f_lower_bound_real_thm` (`Erdos1183/LowerBoundCert.lean`). -/

theorem f_lower_bound_real (n : ℕ) :
    (611 / 1000 : ℝ) * n - (611 / 1000) * ((need 62 62 : ℕ) : ℝ) ≤ (f n : ℝ) :=
  f_lower_bound_real_thm n

/-- Proved from `f_lower_bound_beats_53_88_thm` (`Erdos1183/LowerBoundCert.lean`). -/

theorem f_lower_bound_beats_53_88 (n : ℕ) :
    (53 / 88 : ℝ) * n - (611 / 1000 : ℝ) * ((need 62 62 : ℕ) : ℝ) ≤ (f n : ℝ) :=
  f_lower_bound_beats_53_88_thm n

end

end Upstream

end Erdos1183
