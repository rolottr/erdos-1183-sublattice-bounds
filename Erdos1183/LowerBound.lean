module

public import Mathlib

public import Erdos1183.Upstream

public import Erdos1183.Rounds

/-!
# The uniform lower bound for `f`

From a passing certificate tree (`Erdos1183/Certificate.lean`, `cert_exists_thm`, exported as
`cert_exists` in `Solution.lean`) the rounds of
`Erdos1183/Rounds.lean` produce, for every 2-colouring `c` of the subsets of `Fin n` and every `n`,
a monochromatic union/intersection-closed family with at least `611 / 1000` per guaranteed
consumed point.  The run on the pool `univ : Finset (Fin n)` stops with `n < N + U.card`, where
`N = need K K` is the pool bound (`K` the depth of the tree), so at least `n + 1 - N` points are
consumed and one colour has at least `611 (n + 1 - N) / 1000` members:

* `f_lower_thm` : `611 * (n + 1 - N) ≤ 1000 * f n` (truncated subtraction);
* `f_lower_thm'` : `611 * n ≤ 1000 * f n + 611 * N`, i.e. `f n ≥ 611 n / 1000 - 611 N / 1000`;
* `lower_bound_real` : the same in `ℝ`;
* `lower_bound_implies_53_88` : `f n ≥ 53 n / 88 - 611 N / 1000`, the form `53n/88 - O(1)` of the
  published bound of Ali Uyar (`53 / 88 < 611 / 1000`; see `README.md`).

The additive constant `611 N / 1000` is explicit but enormous (a tower of Ramsey numbers); the
statement is uniform in `n`, and the slope is the point.
-/

@[expose] public section

open scoped Classical

namespace Erdos1183.Upstream

/-- **The uniform lower bound for `f`.**  For a passing certificate tree of depth at most `63`
(so that the masks of its prefixes fit in 64 bits): `611 * (n + 1 - need K K) ≤ 1000 * f n`. -/
theorem f_lower_thm (tree : Cert) (hok : ok 0 0 0 (Cert.node tree (mirror tree)) = true)
    (h63 : depth tree ≤ 63) (n : ℕ) :
    611 * (n + 1 - need (depth tree) (depth tree)) ≤ 1000 * f n := by
  classical
  have key : ∀ c : Finset (Fin n) → Bool, ∃ (b : Bool) (G : Finset (Finset (Fin n))),
      UIClosed G ∧ (∀ X ∈ G, c X = b) ∧
        611 * (n + 1 - need (depth tree) (depth tree)) ≤ 1000 * G.card := by
    intro c
    obtain ⟨b, G, hcl, hmono, hcard⟩ :=
      exists_big_family c tree hok h63 (Finset.univ : Finset (Fin n))
    rw [Finset.card_univ, Fintype.card_fin] at hcard
    exact ⟨b, G, hcl, hmono, hcard⟩
  -- the ceiling of the bound is a uniform lower bound, hence at most f n
  have hm : (611 * (n + 1 - need (depth tree) (depth tree)) + 999) / 1000 ≤ f n := by
    unfold f
    refine le_csSup ⟨Fintype.card (Finset (Fin n)), fun m' hm' => ?_⟩ ?_
    · obtain ⟨ℱ, h, -, -⟩ := hm' (fun _ => true)
      exact h.trans (Finset.card_le_univ ℱ)
    · show ∀ c : Finset (Fin n) → Bool, _
      intro c
      obtain ⟨b, G, hcl, hmono, hcard⟩ := key c
      exact ⟨G, by omega, ⟨b, hmono⟩, isSublattice_of_UIClosed hcl⟩
  have hdiv := Nat.div_add_mod (611 * (n + 1 - need (depth tree) (depth tree)) + 999) 1000
  have hmod : (611 * (n + 1 - need (depth tree) (depth tree)) + 999) % 1000 < 1000 :=
    Nat.mod_lt _ (by norm_num)
  omega

/-- **The uniform lower bound for `f`, without truncated subtraction.** -/
theorem f_lower_thm' (tree : Cert) (hok : ok 0 0 0 (Cert.node tree (mirror tree)) = true)
    (h63 : depth tree ≤ 63) (n K : ℕ) (hK : depth tree = K) :
    611 * n ≤ 1000 * f n + 611 * need K K := by
  have h := f_lower_thm tree hok h63 n
  rw [hK] at h
  omega

/-- **The uniform lower bound for `f` over the reals.** -/
theorem lower_bound_real (n K : ℕ) (h : 611 * n ≤ 1000 * f n + 611 * need K K) :
    (611 / 1000 : ℝ) * n - (611 / 1000) * ((need K K : ℕ) : ℝ) ≤ (f n : ℝ) := by
  have h' : (611 * n : ℝ) ≤ 1000 * (f n : ℝ) + 611 * ((need K K : ℕ) : ℝ) := by exact_mod_cast h
  have h2 := mul_le_mul_of_nonneg_right h' (show (0 : ℝ) ≤ (1000 : ℝ)⁻¹ by positivity)
  ring_nf at h2 ⊢
  linarith

/-- **The bound in the form `53n / 88 - O(1)`.**  The coefficient `53 / 88` is the one published
by Ali Uyar; `53 / 88 < 611 / 1000`, so the lower bound here implies that one (with this
additive constant). -/
theorem lower_bound_implies_53_88 (n K : ℕ) (h : (611 / 1000 : ℝ) * n - (611 / 1000 : ℝ) * ((need K K : ℕ) : ℝ) ≤ (f n : ℝ)) :
    (53 / 88 : ℝ) * n - (611 / 1000 : ℝ) * ((need K K : ℕ) : ℝ) ≤ (f n : ℝ) := by
  have hle : (53 / 88 : ℝ) ≤ (611 / 1000 : ℝ) := by
    rw [div_le_div_iff₀ (by norm_num) (by norm_num)]
    norm_num
  have hmul := mul_le_mul_of_nonneg_right hle (Nat.cast_nonneg n)
  linarith

end Erdos1183.Upstream
