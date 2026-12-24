module

public import Mathlib

public import Erdos1183.Extremal

/-!
# The valid single-weight bound and the failure of the naive cut lemmas

For `t ∈ T` with `t < tmax T` the single-weight multiset `{tmax T - t}` is cube-valid, so
`UBdir UB T ≥ 1 + UB (T ∩ [0, t])` (`ubdir_single_weight_lower`; only the one-sided functional
`UBdir` satisfies this, not the minimum `UB`).  The largest of these bounds is the top-element cut
`H T ≤ 1 + H {s ∈ T | s < tmax T}`, and the corresponding statement for the exact function `H` is
*false*: on `T = {0, 1, 2, 3}`, `H T = 8` while `1 + H {0,1,2} = 5`.  Likewise `H` is not subadditive over separated bands
`max A < min B` (`8 > 2 + 2`) and the band cut lemma
`H (A ⊔ B) ≤ H (A ∪ {min B}) + H ({max A} ∪ B) - 1` fails for separated bands (`8 > 4 + 4 - 1`).
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

/-- `ap 1 1 2 = {1, 2, 3}`, `ap 2 1 1 = {2, 3}`, `ap 0 1 1 = {0, 1}`. -/
theorem ap_123 : ap 1 1 2 = {1, 2, 3} := by decide

theorem ap_23 : ap 2 1 1 = {2, 3} := by decide

theorem ap_01 : ap 0 1 1 = {0, 1} := by decide

theorem tmax_cube4 : tmax ({0, 1, 2, 3} : Finset ℕ) = 3 := by decide

theorem tmax_cube3 : tmax ({0, 1, 2} : Finset ℕ) = 2 := by decide

theorem ub_cube4 : UB ({0, 1, 2, 3} : Finset ℕ) = 8 := by
  rw [ub_eq_two_pow_thm (T := {0, 1, 2, 3}) (by decide) (by intro k hk; rw [tmax_cube4] at hk; interval_cases k <;> simp),
    tmax_cube4]
  decide

theorem ub_cube3 : UB ({0, 1, 2} : Finset ℕ) = 4 := by
  rw [ub_eq_two_pow_thm (T := {0, 1, 2}) (by decide) (by intro k hk; rw [tmax_cube3] at hk; interval_cases k <;> simp),
    tmax_cube3]
  decide

/-- `H {0,1,2,3} = 8` (the powerset of a 3-element set). -/
theorem H_cube4_thm : H {0, 1, 2, 3} = 8 := by
  apply Nat.le_antisymm
  · exact (H_le_ub_thm _).trans_eq ub_cube4
  · have h := H_ge (T := {0, 1, 2, 3}) (uiClosed_powerset (Finset.range 3))
      (fun A hA => by
        have hsub := Finset.mem_powerset.mp hA
        have hcard := Finset.card_le_card hsub
        rw [Finset.card_range] at hcard
        interval_cases k : A.card <;> decide)
    rw [Finset.card_powerset, Finset.card_range] at h
    exact h

/-- `H {0,1,2} = 4`. -/
theorem H_cube3 : H {0, 1, 2} = 4 := by
  apply Nat.le_antisymm
  · exact (H_le_ub_thm _).trans_eq ub_cube3
  · have h := H_ge (T := {0, 1, 2}) (uiClosed_powerset (Finset.range 2))
      (fun A hA => by
        have hsub := Finset.mem_powerset.mp hA
        have hcard := Finset.card_le_card hsub
        rw [Finset.card_range] at hcard
        interval_cases k : A.card <;> decide)
    rw [Finset.card_powerset, Finset.card_range] at h
    exact h

/-- `H {1,2,3} = 4` (an arithmetic progression with base `1`). -/
theorem H_123 : H {1, 2, 3} = 4 := by
  rw [← ap_123]
  exact H_ap_thm 1 1 2 (by omega)

/-- `H {2,3} = 2`. -/
theorem H_23 : H {2, 3} = 2 := by
  rw [← ap_23]
  exact H_ap_thm 2 1 1 (by omega)

/-- `H {0,1} = 2`. -/
theorem H_01 : H {0, 1} = 2 := by
  rw [← ap_01]
  exact H_ap_thm 0 1 1 (by omega)

/-- **The valid single-weight bound**: for `t ∈ T`, `t < tmax T`, the single-weight multiset
`{tmax T - t}` is cube-valid and gives `UBdir UB T ≥ 1 + UB (T ∩ [0, t])`.  (Only the one-sided
functional satisfies this; `UB T` is the minimum of two such functionals.) -/
theorem ubdir_single_weight_lower {T : Finset ℕ} {t : ℕ} (ht : t ∈ T) (hlt : t < tmax T) :
    1 + UB (T.filter (fun s => s ≤ t)) ≤ UBdir UB T := by
  have hT : T.Nonempty := ⟨t, ht⟩
  have htmax := le_tmax ht
  have hWcv : Multiset.cons (tmax T - t) 0 ∈ cubeValid T := by
    have hpos : ∀ x ∈ Multiset.cons (tmax T - t) (0 : Multiset ℕ), 1 ≤ x := by
      intro x hx
      rcases Multiset.mem_cons.mp hx with h | h
      · omega
      · exact absurd h (Multiset.notMem_zero x)
    have hsum : (Multiset.cons (tmax T - t) (0 : Multiset ℕ)).sum ≤ tmax T := by
      show tmax T - t + 0 ≤ tmax T
      omega
    refine mem_cubeValid_iff.mpr ⟨mem_cands hpos _ hsum, by simp, hsum, ?_⟩
    intro S hS
    rw [singleton_powerset] at hS
    rcases Multiset.mem_add.mp hS with h | h
    · obtain rfl := Multiset.mem_singleton.mp h
      simpa using tmax_mem hT
    · obtain rfl := Multiset.mem_singleton.mp h
      simp only [Multiset.sum_cons, Multiset.sum_zero, add_zero, Nat.sub_sub_self htmax]
      exact ht
  have hval := le_UBdir_of_mem hWcv UB
  have hWp : (Multiset.cons (tmax T - t) (0 : Multiset ℕ)).powerset.filter
      (fun S => S ≠ Multiset.cons (tmax T - t) 0) = {0} := by
    rw [singleton_powerset, Multiset.filter_add, Multiset.filter_singleton,
      Multiset.filter_singleton]
    simp
  rw [hWp] at hval
  have hTS : TS T (Multiset.cons (tmax T - t) 0) 0 = T.filter (fun s => s ≤ t) := by
    ext s
    rw [mem_TS_iff]
    constructor
    · intro hs
      obtain ⟨hsT, hle, -⟩ := hs
      have hle' : s + (tmax T - t) ≤ tmax T := by
        simpa using hle
      have h3 : s ≤ tmax T - (tmax T - t) := Nat.le_sub_of_add_le hle'
      rw [Nat.sub_sub_self htmax] at h3
      exact Finset.mem_filter.mpr ⟨hsT, h3⟩
    · intro hs
      have hmem := Finset.mem_filter.mp hs
      refine ⟨hmem.1, ?_, ?_⟩
      · have h2 : s + (tmax T - t) ≤ t + (tmax T - t) := Nat.add_le_add_right hmem.2 _
        rw [Nat.add_sub_cancel' htmax] at h2
        simpa using h2
      · intro S' hS'
        have hS0 : S' = 0 := by
          simpa using hS'
        rw [hS0]
        simp
        exact hmem.1
  simp only [hTS, Multiset.map_singleton, Multiset.sum_singleton] at hval
  exact hval

/-- **The naive top-element cut lemma fails for `H`**: for nonempty `T`,
`H T ≤ 1 + H {s ∈ T | s < tmax T}` is false (`T = {0, 1, 2, 3}`: `8 > 1 + 4`).  This is the strongest
single-weight cut, the largest of the bounds `ubdir_single_weight_lower`; a lower cut point is not
quantified because cutting at `min T` already fails for a chain (`1 + H {min T} = 2`), which says
nothing about branching.  (The valid form of the idea is `ubdir_single_weight_lower`, for
`UBdir`.) -/
theorem cut_single_false_thm :
    ¬ ∀ (T : Finset ℕ), T.Nonempty → H T ≤ 1 + H (T.filter (fun s => s < tmax T)) := by
  intro h
  have h2 := h {0, 1, 2, 3} (by decide)
  have hf : ({0, 1, 2, 3} : Finset ℕ).filter (fun s => s < tmax {0, 1, 2, 3}) = {0, 1, 2} := by
    rw [tmax_cube4]
    decide
  rw [hf, H_cube4_thm, H_cube3] at h2
  omega

/-- **`H` is not subadditive over separated bands**: even when `max A < min B`,
`H (A ⊔ B) ≤ H A + H B` fails (`A = {0, 1}`, `B = {2, 3}`: `8 > 2 + 2`). -/
theorem subadditive_false_thm :
    ¬ ∀ (A B : Finset ℕ) (hA : A.Nonempty) (hB : B.Nonempty), A.max' hA < B.min' hB →
      H (A ∪ B) ≤ H A + H B := by
  intro h
  have h2 := h {0, 1} {2, 3} (by decide) (by decide) (by simp)
  have hu : ({0, 1} ∪ {2, 3} : Finset ℕ) = {0, 1, 2, 3} := by decide
  rw [hu, H_cube4_thm, H_01, H_23] at h2
  omega

/-- **`H` is not submultiplicative over separated bands**: even when `max A < min B`,
`H (A ⊔ B) ≤ H A * H B` fails (`A = {0, 1}`, `B = {2, 3}`: `8 > 2 * 2`). -/
theorem submultiplicative_false :
    ¬ ∀ (A B : Finset ℕ) (hA : A.Nonempty) (hB : B.Nonempty), A.max' hA < B.min' hB →
      H (A ∪ B) ≤ H A * H B := by
  intro h
  have h2 := h {0, 1} {2, 3} (by decide) (by decide) (by simp)
  have hu : ({0, 1} ∪ {2, 3} : Finset ℕ) = {0, 1, 2, 3} := by decide
  rw [hu, H_cube4_thm, H_01, H_23] at h2
  omega

/-- **The band cut lemma fails for separated bands**:
`H (A ⊔ B) ≤ H (A ∪ {min B}) + H ({max A} ∪ B) - 1` is false even when `max A < min B`
(`A = {0, 1}`, `B = {2, 3}`: `8 > 4 + 4 - 1`). -/
theorem cut_band_false_thm :
    ¬ ∀ (A B : Finset ℕ) (hA : A.Nonempty) (hB : B.Nonempty), A.max' hA < B.min' hB →
      H (A ∪ B) ≤ H (A ∪ {B.min' hB}) + H ({A.max' hA} ∪ B) - 1 := by
  intro h
  have hA : ({0, 1} : Finset ℕ).Nonempty := by decide
  have hB : ({2, 3} : Finset ℕ).Nonempty := by decide
  have hmin : ({2, 3} : Finset ℕ).min' hB = 2 := by simp
  have hmax : ({0, 1} : Finset ℕ).max' hA = 1 := by simp
  have h2 := h {0, 1} {2, 3} hA hB (by rw [hmax, hmin]; decide)
  rw [hmin, hmax] at h2
  have hu : ({0, 1} ∪ {2, 3} : Finset ℕ) = {0, 1, 2, 3} := by decide
  have hu1 : ({0, 1} ∪ {2} : Finset ℕ) = {0, 1, 2} := by decide
  have hu2 : ({1} ∪ {2, 3} : Finset ℕ) = {1, 2, 3} := by decide
  rw [hu, hu1, hu2, H_cube4_thm, H_cube3, H_123] at h2
  omega

end Erdos1183
