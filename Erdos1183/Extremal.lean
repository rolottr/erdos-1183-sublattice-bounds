module

public import Mathlib

public import Erdos1183.Main

/-!
# The extremal function `H T` and tightness

`H T` is the largest size of a union/intersection-closed family of finite sets of naturals whose
member cardinalities all lie in `T`.  The main theorem gives `H T ≤ UB T` (`H_le_ub_thm`), and the
bound is exact where it is tested: `UB T = 2 ^ tmax T` on a full cube `T ⊇ {0, …, tmax T}`
(`ub_eq_two_pow_thm`; the powerset of a `tmax T`-element set), `UB T = 2 ^ n` on an arithmetic
progression `T = {a + k d | k ≤ n}` (`ub_ap_thm`), and `H T = 2 ^ n` there (`H_ap_thm`; the powerset
of `n` cells of size `d` over a base set of size `a`; a full cube is the case `a = 0`, `d = 1`).
The failure of the naive top-element, additive and band cut lemmas, starting from the exact value
`H {0,1,2,3} = 8`, is proved in `Erdos1183/Cut.lean`.
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

/-! ### Auxiliary multiset bounds -/

theorem multiset_sum_le_card_mul {ι : Type*} [DecidableEq ι] (f : ι → ℕ) (c : ℕ) :
    ∀ l : Multiset ι, (∀ x ∈ l, f x ≤ c) → (l.map f).sum ≤ l.card * c := by
  intro l
  induction l using Multiset.induction_on with
  | empty => intro _; simp
  | cons a l ih =>
    intro h
    rw [Multiset.map_cons, Multiset.sum_cons, Multiset.card_cons, Nat.add_mul, Nat.one_mul]
    have h1 := h a (Multiset.mem_cons_self a l)
    have h2 := ih fun x hx => h x (Multiset.mem_cons_of_mem hx)
    omega

theorem mem_le_sum {x : ℕ} {W : Multiset ℕ} (h : x ∈ W) : x ≤ W.sum := by
  induction W using Multiset.induction_on with
  | empty => exact absurd h (Multiset.notMem_zero x)
  | cons a W ih =>
    rcases Multiset.mem_cons.mp h with h | h
    · rw [h, Multiset.sum_cons]
      exact Nat.le_add_right a W.sum
    · rw [Multiset.sum_cons]
      exact Nat.le_add_left _ _ |>.trans (Nat.add_le_add_left (ih h) a)

theorem card_le_sum_of_one_le : ∀ W : Multiset ℕ, (∀ x ∈ W, 1 ≤ x) → W.card ≤ W.sum := by
  intro W
  induction W using Multiset.induction_on with
  | empty => intro _; simp
  | cons a W ih =>
    intro h
    rw [Multiset.card_cons, Multiset.sum_cons]
    have ha := h a (Multiset.mem_cons_self a W)
    have hw := ih fun x hx => h x (Multiset.mem_cons_of_mem hx)
    omega

/-- The proper sub-multisets of `W` number `2 ^ |W| - 1` (with multiplicity). -/
theorem card_powerset_filter_ne (W : Multiset ℕ) :
    (W.powerset.filter (fun S => S ≠ W)).card = 2 ^ W.card - 1 := by
  induction W using Multiset.induction_on with
  | empty => simp
  | cons a W ih =>
    rw [Multiset.powerset_cons, Multiset.filter_add, Multiset.card_add]
    have h1 : W.powerset.filter (fun S => S ≠ Multiset.cons a W) = W.powerset := by
      refine Multiset.filter_eq_self.2 ?_
      intro S hS hSeq
      have hle := Multiset.mem_powerset.mp hS
      have hc := Multiset.le_iff_count.mp hle a
      rw [hSeq, Multiset.count_cons_self] at hc
      omega
    have h2 : (Multiset.map (Multiset.cons a) W.powerset).filter (fun S => S ≠ Multiset.cons a W)
        = Multiset.map (Multiset.cons a) (W.powerset.filter (fun S => S ≠ W)) := by
      rw [Multiset.filter_map]
      congr 1
      apply Multiset.filter_congr
      intro S _
      simp
    rw [h1, h2, Multiset.card_map, ih, Multiset.card_cons, Nat.pow_succ, Multiset.card_powerset]
    have := Nat.two_pow_pos W.card
    omega

/-- The arithmetic behind the tightness bounds. -/
theorem pow_bound_arith (A B C D : ℕ) (hA : 1 ≤ A) (hAB : A ≤ B) (hC : 1 ≤ C)
    (hBC : B * C = D) : 1 + (A - 1) * C ≤ D := by
  have hB : 1 ≤ B := hA.trans hAB
  have h1 : (B - 1) * C + C = D := by
    have h2 : B - 1 + 1 = B := Nat.sub_add_cancel hB
    calc (B - 1) * C + C = (B - 1 + 1) * C := by rw [add_mul, one_mul]
      _ = B * C := by rw [h2]
      _ = D := hBC
  have h3 : (A - 1) * C ≤ (B - 1) * C := Nat.mul_le_mul_right C (Nat.sub_le_sub_right hAB 1)
  omega

/-! ### Tightness: the bound is at most a power of two -/

theorem dvd_sum_of_dvd {d : ℕ} : ∀ W : Multiset ℕ, (∀ x ∈ W, d ∣ x) → d ∣ W.sum := by
  intro W
  induction W using Multiset.induction_on with
  | empty => intro _; simp
  | cons a W ih =>
    intro h
    rw [Multiset.sum_cons]
    exact Nat.dvd_add (h a (Multiset.mem_cons_self a W))
      (ih fun x hx => h x (Multiset.mem_cons_of_mem hx))

theorem card_mul_le_sum_of_dvd (d : ℕ) : ∀ W : Multiset ℕ, (∀ x ∈ W, d ∣ x) →
    (∀ x ∈ W, 1 ≤ x) → W.card * d ≤ W.sum := by
  intro W
  induction W using Multiset.induction_on with
  | empty => intro _ _; simp
  | cons a W ih =>
    intro h hpos
    rw [Multiset.card_cons, Multiset.sum_cons, Nat.add_mul, Nat.one_mul]
    have ha : d ≤ a := Nat.le_of_dvd (hpos a (Multiset.mem_cons_self a W)) (h a (Multiset.mem_cons_self a W))
    have hw : W.card * d ≤ W.sum :=
      ih (fun x hx => h x (Multiset.mem_cons_of_mem hx)) (fun x hx => hpos x (Multiset.mem_cons_of_mem hx))
    omega

/-- The one-sided functional at `T` is at most `2 ^ (tmax T / d)` when every element of `T`
is a multiple of `d`, given the bound for all smaller size sets. -/
theorem UBdir_le_two_pow_div {d : ℕ} {T : Finset ℕ} (hd : 0 < d) (hdiv : ∀ t ∈ T, d ∣ t)
    (hIH : ∀ T' : Finset ℕ, T'.card < T.card → T'.Nonempty → (∀ t ∈ T', d ∣ t) →
      UB T' ≤ 2 ^ (tmax T' / d)) :
    UBdir UB T ≤ 2 ^ (tmax T / d) := by
  have hdtmax : d ∣ tmax T := by
    by_cases hT : T.Nonempty
    · exact hdiv _ (tmax_mem hT)
    · have hT0 : T = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun t ht => hT ⟨t, ht⟩
      rw [hT0]
      simp [tmax]
  refine UBdir_le ?_
  intro W hW
  obtain ⟨-, -, hsum, -⟩ := mem_cubeValid_iff.mp hW
  have hWpos : ∀ x ∈ W, 1 ≤ x := fun x hx => (mem_cubeValid_iff.mp hW).pos hx
  have hdW : ∀ x ∈ W, d ∣ x := by
    intro x hx
    have hxle : x ≤ W.sum := mem_le_sum hx
    have hxT : tmax T - x ∈ T := by
      have h3 := (mem_cubeValid_iff.mp hW).2.2.2 {x}
        (Multiset.mem_powerset.mpr (Multiset.singleton_le.2 hx))
      simpa [Multiset.sum_singleton] using h3
    have hd' := hdiv _ hxT
    rw [← Nat.sub_sub_self (le_trans hxle hsum)]
    exact Nat.dvd_sub hdtmax hd'
  have hdsum : d ∣ W.sum := dvd_sum_of_dvd W hdW
  have hcard : W.card ≤ W.sum / d :=
    (Nat.le_div_iff_mul_le hd).mpr (card_mul_le_sum_of_dvd d W hdW hWpos)
  have hterm : ∀ S ∈ W.powerset.filter (fun S => S ≠ W),
      UB (TS T W S) ≤ 2 ^ ((tmax T - W.sum) / d) := by
    intro S hS
    obtain ⟨hmem, -⟩ := Multiset.mem_filter.mp hS
    have hlt := TS_card_lt_card (mem_cubeValid_iff.mp hW) hmem
    by_cases hTS : (TS T W S).Nonempty
    · have h1 := hIH _ hlt hTS (fun t ht => hdiv t (TS_subset T W S ht))
      have h2 : tmax (TS T W S) ≤ tmax T - W.sum := by
        refine tmax_le ?_
        intro s hs
        have h3 := (mem_TS_iff.mp hs).2.1
        omega
      exact h1.trans (Nat.pow_le_pow_right (by omega) (Nat.div_le_div_right h2))
    · have h0' : TS T W S = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun x hx => hTS ⟨x, hx⟩
      rw [h0', UB_empty]
      exact Nat.zero_le _
  have hsumUB : ((W.powerset.filter (fun S => S ≠ W)).map
      (fun S => UB (TS T W S))).sum ≤ (2 ^ W.card - 1) * 2 ^ ((tmax T - W.sum) / d) := by
    refine le_trans (multiset_sum_le_card_mul _ _ _ (fun S hS => hterm S hS)) ?_
    rw [card_powerset_filter_ne]
  have hA : tmax T / d * d = tmax T := Nat.div_mul_cancel hdtmax
  have hB : W.sum / d * d = W.sum := Nat.div_mul_cancel hdsum
  have hq : W.sum / d ≤ tmax T / d :=
    (Nat.le_div_iff_mul_le hd).mpr (by rw [hB]; exact hsum)
  have hdivsub : (tmax T - W.sum) / d = tmax T / d - W.sum / d := by
    have hkey : tmax T - W.sum = (tmax T / d - W.sum / d) * d := by
      rw [Nat.sub_mul (tmax T / d) (W.sum / d) d, hA, hB]
    rw [hkey, Nat.mul_div_cancel _ hd]
  rw [hdivsub] at hsumUB
  refine le_trans (Nat.add_le_add_left hsumUB 1) ?_
  refine pow_bound_arith (2 ^ W.card) (2 ^ (W.sum / d)) (2 ^ (tmax T / d - W.sum / d))
    (2 ^ (tmax T / d)) (Nat.one_le_two_pow) ?_ (Nat.one_le_two_pow) ?_
  · exact Nat.pow_le_pow_right (by omega) hcard
  · rw [← Nat.pow_add]
    congr 1
    rw [Nat.add_comm]
    exact Nat.sub_add_cancel hq

/-- **Tightness bound.**  If every element of `T` is a multiple of `d`, then
`UB T ≤ 2 ^ (tmax T / d)`. -/
theorem ub_le_two_pow_div_aux : ∀ (n : ℕ) (d : ℕ) (T : Finset ℕ), T.card ≤ n → 0 < d →
    (∀ t ∈ T, d ∣ t) → T.Nonempty → UB T ≤ 2 ^ (tmax T / d) := by
  intro n
  induction n with
  | zero =>
    intro d T hc _ _ hne
    exact absurd (Finset.card_eq_zero.mp (Nat.le_zero.mp hc)) hne.ne_empty
  | succ n ih =>
    intro d T hc hd hdiv hne
    rcases Nat.lt_or_ge T.card 2 with h2 | h2
    · have h1 : T.card = 1 := by
        have hpos := Finset.card_pos.mpr hne
        omega
      rw [show UB T = T.card from UBfuel_eq_of_le_one h1.le, h1]
      exact Nat.one_le_two_pow
    · have hIH : ∀ T' : Finset ℕ, T'.card < T.card → T'.Nonempty → (∀ t ∈ T', d ∣ t) →
          UB T' ≤ 2 ^ (tmax T' / d) :=
        fun T' hlt hne' hdiv' =>
          ih d T' (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le hlt hc)) hd hdiv' hne'
      rw [UB_rec h2]
      exact min_le_iff.mpr (Or.inl (UBdir_le_two_pow_div hd hdiv hIH))

/-- **Tightness on full cubes: `UB T ≤ 2 ^ tmax T` for every nonempty `T`.** -/
theorem ub_le_two_pow {T : Finset ℕ} (hT : T.Nonempty) : UB T ≤ 2 ^ tmax T := by
  have h := ub_le_two_pow_div_aux T.card 1 T (Nat.le_refl _) (by omega) (fun _ _ => Nat.one_dvd _) hT
  simpa using h

/-- The reflected bound: `UB T ≤ 2 ^ (tmax T - min T)`. -/
theorem ub_le_two_pow_reflect {T : Finset ℕ} (hT : T.Nonempty) :
    UB T ≤ 2 ^ (tmax T - T.min' hT) := by
  rcases Nat.lt_or_ge T.card 2 with h2 | h2
  · have h1 : T.card = 1 := by
      have hpos := Finset.card_pos.mpr hT
      omega
    rw [show UB T = T.card from UBfuel_eq_of_le_one h1.le, h1]
    exact Nat.one_le_two_pow
  · rw [UB_rec h2]
    refine le_trans (min_le_right _ _) ?_
    refine le_trans (UBdir_le_two_pow_div (d := 1) (by omega) (fun _ _ => Nat.one_dvd _) ?_) ?_
    · intro T' _ hne'
      simpa using ub_le_two_pow hne'
    · simp
      rw [tmax_reflect hT]

/-- The powerset of a finite set is union/intersection-closed. -/
theorem uiClosed_powerset (r : Finset ℕ) : UIClosed r.powerset := by
  intro A hA B hB
  have hA' := Finset.mem_powerset.mp hA
  have hB' := Finset.mem_powerset.mp hB
  exact ⟨Finset.mem_powerset.mpr (Finset.union_subset hA' hB'),
    Finset.mem_powerset.mpr (Finset.inter_subset_left.trans hA')⟩

/-- **Tightness on full cubes: `UB T = H T = 2 ^ tmax T` whenever `{0, …, tmax T} ⊆ T`.** -/
theorem ub_eq_two_pow_thm {T : Finset ℕ} (hT : T.Nonempty) (hmem : ∀ k ≤ tmax T, k ∈ T) :
    UB T = 2 ^ tmax T := by
  apply Nat.le_antisymm (ub_le_two_pow hT)
  have h1 : (Finset.range (tmax T)).powerset.card = 2 ^ tmax T := by
    rw [Finset.card_powerset, Finset.card_range]
  have h2 := ub_main_thm T (Finset.range (tmax T)).powerset (uiClosed_powerset _)
    (fun A hA => hmem A.card ((Finset.card_le_card (Finset.mem_powerset.mp hA)).trans
      (by rw [Finset.card_range])))
  rw [h1] at h2
  exact h2

/-! ### Relabelling families into sets of naturals -/

/-- Any finite u/i-closed family over any finite-set type can be relabelled into a family of
sets of naturals with the same cardinality, closure and member sizes. -/
theorem exists_transfer {α : Type*} [DecidableEq α] {T : Finset ℕ} (F : Finset (Finset α))
    (hF : UIClosed F) (hs : ∀ A ∈ F, A.card ∈ T) :
    ∃ G : Finset (Finset ℕ), UIClosed G ∧ (∀ A ∈ G, A.card ∈ T) ∧ G.card = F.card := by
  classical
  have hAsub : ∀ A ∈ F, A ⊆ F.biUnion id := fun A hA => Finset.subset_biUnion_of_mem id hA
  let e : ↥(F.biUnion id) ≃ Fin (Fintype.card ↥(F.biUnion id)) := Fintype.equivFin _
  let g : α → ℕ := fun x => if h : x ∈ F.biUnion id then ((e ⟨x, h⟩ : Fin _) : ℕ) else 0
  have hginj : ∀ x ∈ F.biUnion id, ∀ y ∈ F.biUnion id, g x = g y → x = y := by
    intro x hx y hy hxy
    have h1 : g x = ((e ⟨x, hx⟩ : Fin _) : ℕ) := by
      unfold g
      split
      · rfl
      · exact absurd hx (by assumption)
    have h2 : g y = ((e ⟨y, hy⟩ : Fin _) : ℕ) := by
      unfold g
      split
      · rfl
      · exact absurd hy (by assumption)
    rw [h1, h2] at hxy
    have h3 : (e ⟨x, hx⟩ : Fin _) = (e ⟨y, hy⟩ : Fin _) := Fin.val_injective hxy
    exact congrArg Subtype.val (e.injective h3)
  have hsubU : ∀ A ∈ F, ∀ x ∈ A, x ∈ F.biUnion id := fun A hA x hx => hAsub A hA hx
  refine ⟨F.image fun A => A.image g, ?_, ?_, ?_⟩
  · intro X hX Y hY
    obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp hX
    obtain ⟨B, hB, rfl⟩ := Finset.mem_image.mp hY
    constructor
    · exact Finset.mem_image.mpr ⟨A ∪ B, (hF hA hB).1, (Finset.image_union _ _)⟩
    · refine Finset.mem_image.mpr ⟨A ∩ B, (hF hA hB).2, ?_⟩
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
    rw [Finset.card_image_of_injOn (fun x hx y hy h => hginj x (hsubU A hA x hx) y (hsubU A hA y hy) h)]
    exact hs A hA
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

/-! ### The exact extremal function `H` -/

/-- `H T`: the largest size of a union/intersection-closed family of sets of naturals whose
member cardinalities all lie in `T`. -/
noncomputable def H (T : Finset ℕ) : ℕ :=
  Nat.findGreatest
    (fun n => ∃ G : Finset (Finset ℕ), UIClosed G ∧ (∀ A ∈ G, A.card ∈ T) ∧ G.card = n)
    (2 ^ (2 ^ (tmax T + 1)))

theorem H_spec (T : Finset ℕ) : ∃ G : Finset (Finset ℕ), UIClosed G ∧ (∀ A ∈ G, A.card ∈ T) ∧
    G.card = H T :=
  Nat.findGreatest_spec (P := fun n => ∃ G : Finset (Finset ℕ), UIClosed G ∧
      (∀ A ∈ G, A.card ∈ T) ∧ G.card = n) (n := 2 ^ (2 ^ (tmax T + 1))) (m := 0) (by simp)
    ⟨∅, fun A hA _ => absurd hA (Finset.notMem_empty A),
    fun A hA => absurd hA (Finset.notMem_empty A), rfl⟩

/-- Every family with sizes in `T` has at most `H T` members. -/
theorem two_pow_gt : ∀ k : ℕ, k < 2 ^ k
  | 0 => by decide
  | k + 1 => by
      have ih := two_pow_gt k
      rw [Nat.pow_succ]
      omega

theorem H_ge {T : Finset ℕ} {G : Finset (Finset ℕ)} (hG : UIClosed G)
    (hs : ∀ A ∈ G, A.card ∈ T) : G.card ≤ H T := by
  have hbound : G.card ≤ 2 ^ (2 ^ (tmax T + 1)) := by
    by_cases h : G.Nonempty
    · have hU : G.biUnion id ∈ G := UIClosed.biUnion_mem hG (fun _ h => h) h
      have hUcard : (G.biUnion id).card ≤ tmax T := le_tmax (hs _ hU)
      have hsub : G ⊆ (G.biUnion id).powerset := fun A hA =>
        Finset.mem_powerset.mpr (Finset.subset_biUnion_of_mem id hA)
      have hlt : tmax T + 1 < 2 ^ (tmax T + 1) := two_pow_gt (tmax T + 1)
      calc G.card ≤ ((G.biUnion id).powerset).card := Finset.card_le_card hsub
        _ = 2 ^ (G.biUnion id).card := Finset.card_powerset _
        _ ≤ 2 ^ tmax T := Nat.pow_le_pow_right (by omega) hUcard
        _ ≤ 2 ^ (2 ^ (tmax T + 1)) := Nat.pow_le_pow_right (by omega) (by omega)
    · have h0 : G = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun A hA => h ⟨A, hA⟩
      subst h0
      simp
  exact Nat.le_findGreatest hbound ⟨G, hG, hs, rfl⟩

/-- `H` is bounded by any bound valid for all families with sizes in `T`. -/
theorem H_le {T : Finset ℕ} {c : ℕ}
    (h : ∀ G : Finset (Finset ℕ), UIClosed G → (∀ A ∈ G, A.card ∈ T) → G.card ≤ c) :
    H T ≤ c := by
  obtain ⟨G, hG, hs, hcard⟩ := H_spec T
  rw [← hcard]
  exact h G hG hs

/-- **`H T ≤ UB T`.** -/
theorem H_le_ub_thm (T : Finset ℕ) : H T ≤ UB T := H_le (fun G hG hs => ub_main_thm T G hG hs)

/-- `H` bounds families over any finite-set type. -/
theorem H_ge_general {α : Type*} [DecidableEq α] {T : Finset ℕ} {G : Finset (Finset α)}
    (hG : UIClosed G) (hs : ∀ A ∈ G, A.card ∈ T) : G.card ≤ H T := by
  obtain ⟨G', hG', hs', hcard⟩ := exists_transfer G hG hs
  rw [← hcard]
  exact H_ge hG' hs'

/-! ### Tightness on arithmetic progressions -/

/-- The arithmetic progression `{a, a + d, …, a + n d}`. -/
noncomputable def ap (a d n : ℕ) : Finset ℕ :=
  Finset.image (fun k => a + k * d) (Finset.range (n + 1))

theorem card_ap (a d n : ℕ) (hd : 0 < d) : (ap a d n).card = n + 1 := by
  rw [ap, Finset.card_image_of_injOn]
  · exact Finset.card_range (n + 1)
  · intro x hx y hy hxy
    have h : x * d = y * d := by
      have h2 := congrArg (fun z => z - a) hxy
      simp only [Nat.add_sub_cancel_left] at h2
      exact h2
    exact Nat.eq_of_mul_eq_mul_right hd h

theorem tmax_ap (a d n : ℕ) : tmax (ap a d n) = a + n * d := by
  apply Nat.le_antisymm
  · rw [tmax, Finset.sup_le_iff]
    intro t ht
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp ht
    simp only [Finset.mem_range] at hk
    have hkd : k * d ≤ n * d := Nat.mul_le_mul_right d (Nat.lt_succ_iff.mp hk)
    show a + k * d ≤ a + n * d
    omega
  · show a + n * d ≤ (ap a d n).sup id
    exact Finset.le_sup (f := id) (Finset.mem_image.mpr ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_refl n)), rfl⟩)

theorem min_ap (a d n : ℕ) (hne : (ap a d n).Nonempty) : (ap a d n).min' hne = a :=
  Nat.le_antisymm
    (Finset.min'_le (ap a d n) a
      (Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ n), by simp⟩))
    (by
      obtain ⟨k, hk, hk'⟩ := Finset.mem_image.mp (Finset.min'_mem (ap a d n) hne)
      rw [← hk']
      exact Nat.le_add_right a (k * d))

/-- The cell-powerset family: a base set of size `a` together with any set of `n` cells of
size `d` (over the type `Fin a ⊕ (Fin n × Fin d)`). -/
noncomputable def cellBase (a n d : ℕ) : Finset (Fin a ⊕ (Fin n × Fin d)) :=
  (Finset.univ : Finset (Fin a)).map Function.Embedding.inl

noncomputable def cells (a n d : ℕ) (S : Finset (Fin n)) : Finset (Fin a ⊕ (Fin n × Fin d)) :=
  (S ×ˢ (Finset.univ : Finset (Fin d))).map
    (Function.Embedding.inr : Fin n × Fin d ↪ Fin a ⊕ (Fin n × Fin d))

theorem disj_cellBase_cells (a n d : ℕ) (S : Finset (Fin n)) :
    Disjoint (cellBase a n d) (cells a n d S) := by
  rw [Finset.disjoint_left]
  intro x hx1 hx2
  simp only [cellBase, cells, Finset.mem_map] at hx1 hx2
  obtain ⟨v, -, hv⟩ := hx1
  obtain ⟨w, -, hw⟩ := hx2
  simp only [Function.Embedding.inl_apply, Function.Embedding.inr_apply] at hv hw
  rw [← hw] at hv
  exact Sum.inl_ne_inr hv

theorem card_member (a n d : ℕ) (S : Finset (Fin n)) :
    (cellBase a n d ∪ cells a n d S).card = a + S.card * d := by
  rw [Finset.card_union_of_disjoint (disj_cellBase_cells a n d S), cellBase, cells,
    Finset.card_map, Finset.card_map, Finset.card_product, Finset.card_univ, Finset.card_univ,
    Fintype.card_fin, Fintype.card_fin]

theorem mem_cells (a n d : ℕ) {S : Finset (Fin n)} {x : Fin a ⊕ (Fin n × Fin d)} :
    x ∈ cells a n d S ↔ ∃ i ∈ S, ∃ j : Fin d, Sum.inr (i, j) = x := by
  simp [cells, Finset.mem_map, Finset.mem_product]

theorem cells_union (a n d : ℕ) (S S' : Finset (Fin n)) :
    cells a n d (S ∪ S') = cells a n d S ∪ cells a n d S' := by
  ext x
  simp only [mem_cells, Finset.mem_union]
  constructor
  · rintro ⟨i, hi, j, rfl⟩
    rcases hi with hi | hi
    · exact Or.inl ⟨i, hi, j, rfl⟩
    · exact Or.inr ⟨i, hi, j, rfl⟩
  · rintro (⟨i, hi, j, rfl⟩ | ⟨i, hi, j, rfl⟩)
    · exact ⟨i, Or.inl hi, j, rfl⟩
    · exact ⟨i, Or.inr hi, j, rfl⟩

theorem cells_inter (a n d : ℕ) (S S' : Finset (Fin n)) :
    cells a n d (S ∩ S') = cells a n d S ∩ cells a n d S' := by
  ext x
  simp only [mem_cells, Finset.mem_inter]
  constructor
  · rintro ⟨i, hi, j, rfl⟩
    exact ⟨⟨i, hi.1, j, rfl⟩, i, hi.2, j, rfl⟩
  · rintro ⟨⟨i, hi, j, hij⟩, ⟨i', hi', j', hij'⟩⟩
    have h : (i, j) = (i', j') := Sum.inr.inj (hij.trans hij'.symm)
    obtain ⟨rfl, rfl⟩ := h
    exact ⟨i, ⟨hi, hi'⟩, j, hij⟩

/-- The cell-powerset family is union/intersection-closed. -/
theorem UIClosed_cellFamily (a n d : ℕ) :
    UIClosed ((Finset.univ : Finset (Fin n)).powerset.image
      (fun S => cellBase a n d ∪ cells a n d S)) := by
  intro X hX Y hY
  obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hX
  obtain ⟨S', hS', rfl⟩ := Finset.mem_image.mp hY
  constructor
  · refine Finset.mem_image.mpr ⟨S ∪ S', Finset.mem_powerset.mpr (Finset.subset_univ _), ?_⟩
    rw [cells_union]
    ext x
    simp
    tauto
  · refine Finset.mem_image.mpr ⟨S ∩ S', Finset.mem_powerset.mpr (Finset.subset_univ _), ?_⟩
    rw [cells_inter]
    ext x
    simp only [Finset.mem_inter, Finset.mem_union]
    tauto

/-- Distinct cell sets give distinct members. -/
theorem member_inj (a n d : ℕ) (hd : 0 < d) {S S' : Finset (Fin n)}
    (heq : cellBase a n d ∪ cells a n d S = cellBase a n d ∪ cells a n d S') : S = S' := by
  have hcells : cells a n d S = cells a n d S' := by
    apply Finset.Subset.antisymm
    · intro x hx
      have hx' : x ∈ cellBase a n d ∪ cells a n d S' := by
        rw [← heq]
        exact Finset.mem_union_right _ hx
      rcases Finset.mem_union.mp hx' with h | h
      · exact absurd hx (Finset.disjoint_left.mp (disj_cellBase_cells a n d S) h)
      · exact h
    · intro x hx
      have hx' : x ∈ cellBase a n d ∪ cells a n d S := by
        rw [heq]
        exact Finset.mem_union_right _ hx
      rcases Finset.mem_union.mp hx' with h | h
      · exact absurd hx (Finset.disjoint_left.mp (disj_cellBase_cells a n d S') h)
      · exact h
  unfold cells at hcells
  have hprod : S ×ˢ (Finset.univ : Finset (Fin d)) = S' ×ˢ (Finset.univ : Finset (Fin d)) :=
    (Finset.map_injective _) hcells
  apply Finset.Subset.antisymm
  · intro i hi
    have hip : (i, ⟨0, hd⟩) ∈ S ×ˢ (Finset.univ : Finset (Fin d)) :=
      Finset.mem_product.mpr ⟨hi, Finset.mem_univ _⟩
    exact (Finset.mem_product.mp (by rw [← hprod]; exact hip)).1
  · intro i hi
    have hip : (i, ⟨0, hd⟩) ∈ S' ×ˢ (Finset.univ : Finset (Fin d)) :=
      Finset.mem_product.mpr ⟨hi, Finset.mem_univ _⟩
    exact (Finset.mem_product.mp (by rw [hprod]; exact hip)).1

theorem card_cellFamily (a n d : ℕ) (hd : 0 < d) :
    ((Finset.univ : Finset (Fin n)).powerset.image
      (fun S => cellBase a n d ∪ cells a n d S)).card = 2 ^ n := by
  rw [Finset.card_image_of_injOn (fun _ _ _ _ heq => member_inj a n d hd heq),
    Finset.card_powerset, Finset.card_univ, Fintype.card_fin]


/-- **Lower bound on arithmetic progressions**: the cell powerset shows `2 ^ n ≤ UB (ap a d n)`. -/
theorem ap_lower (a d n : ℕ) (hd : 0 < d) : 2 ^ n ≤ UB (ap a d n) := by
  obtain ⟨G, hG, hsG, hcard⟩ :=
    exists_transfer ((Finset.univ : Finset (Fin n)).powerset.image
      (fun S => cellBase a n d ∪ cells a n d S)) (UIClosed_cellFamily a n d)
      (fun X hX => by
        obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hX
        rw [card_member]
        have hle : S.card ≤ n := by simpa using Finset.card_le_univ S
        show a + S.card * d ∈ Finset.image (fun k => a + k * d) (Finset.range (n + 1))
        exact Finset.mem_image.mpr ⟨S.card, Finset.mem_range.mpr (Nat.lt_succ_of_le hle), rfl⟩)
  rw [card_cellFamily a n d hd] at hcard
  rw [← hcard]
  exact ub_main_thm _ G hG hsG

/-- **Tightness on arithmetic progressions: `UB (ap a d n) = 2 ^ n`.** -/
theorem ub_ap_thm (a d n : ℕ) (hd : 0 < d) : UB (ap a d n) = 2 ^ n := by
  apply Nat.le_antisymm ?_ (ap_lower a d n hd)
  have hcard : (ap a d n).card = n + 1 := card_ap a d n hd
  have hne : (ap a d n).Nonempty := Finset.card_pos.mp (by rw [hcard]; omega)
  by_cases hn : n = 0
  · subst hn
    rw [show UB (ap a d 0) = (ap a d 0).card from UBfuel_eq_of_le_one (by rw [hcard]), hcard]
    exact le_rfl
  · have h2 : 2 ≤ (ap a d n).card := by omega
    rw [UB_rec h2]
    refine le_trans (min_le_right _ _) ?_
    have hdiv : ∀ t ∈ reflect (ap a d n), d ∣ t := by
      intro t ht
      obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp ht
      obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hs
      simp only [Finset.mem_range] at hk
      rw [tmax_ap a d n, Nat.add_sub_add_left]
      exact Nat.dvd_sub (Nat.dvd_mul_left d n) (Nat.dvd_mul_left d k)
    have hIH : ∀ T' : Finset ℕ, T'.card < (reflect (ap a d n)).card → T'.Nonempty →
        (∀ t ∈ T', d ∣ t) → UB T' ≤ 2 ^ (tmax T' / d) :=
      fun T' _ hne' hdiv' => ub_le_two_pow_div_aux T'.card d T' (Nat.le_refl _) hd hdiv' hne'
    refine le_trans (UBdir_le_two_pow_div hd hdiv hIH) ?_
    rw [tmax_reflect hne, tmax_ap a d n, min_ap a d n hne, Nat.add_sub_cancel_left,
      Nat.mul_comm, Nat.mul_div_cancel_left _ hd]

/-- **Tightness on arithmetic progressions: `H (ap a d n) = 2 ^ n`.** -/
theorem H_ap_thm (a d n : ℕ) (hd : 0 < d) : H (ap a d n) = 2 ^ n := by
  apply Nat.le_antisymm ?_ ?_
  · exact (H_le_ub_thm _).trans_eq (ub_ap_thm a d n hd)
  · obtain ⟨G, hG, hsG, hcard⟩ :=
      exists_transfer ((Finset.univ : Finset (Fin n)).powerset.image
        (fun S => cellBase a n d ∪ cells a n d S)) (UIClosed_cellFamily a n d)
        (fun X hX => by
          obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hX
          rw [card_member]
          have hle : S.card ≤ n := by simpa using Finset.card_le_univ S
          show a + S.card * d ∈ Finset.image (fun k => a + k * d) (Finset.range (n + 1))
          exact Finset.mem_image.mpr ⟨S.card, Finset.mem_range.mpr (Nat.lt_succ_of_le hle), rfl⟩)
    rw [card_cellFamily a n d hd] at hcard
    rw [← hcard]
    exact H_ge hG hsG

end Erdos1183
