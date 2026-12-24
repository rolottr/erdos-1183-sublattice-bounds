module

public import Mathlib

public import Erdos1183.Birkhoff
public import Erdos1183.UB
public import Erdos1183.Bridge

/-!
# The complete maximal-antichain upper bound theorem

**Main theorem.**  For every finite size set `T` and every finite union/intersection-closed
family `F` of finite sets whose member cardinalities all lie in `T`, `|F| ≤ UB T`.

The proof runs over the poset of join-irreducibles of `F` (Birkhoff's representation theorem
at the set level, `Erdos1183.Basic`/`Birkhoff`): the maximal join-irreducibles `M` form an
antichain with positive weights `w`, the family splits into the fibres of `A ↦ (↓A) ∩ M`, the
fibre of `M` is the top, and every other fibre `S` is a union/intersection-closed family whose
sizes lie in the shifted set `TS T W S`.  Induction on `|T|` then gives the recurrence bound,
and the complement family gives the reflected bound.
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

/-! ### Maximal join-irreducibles -/

/-- The maximal elements of the poset of join-irreducibles of `F`. -/
noncomputable def Mx (F : Finset (Finset ℕ)) (L : Finset ℕ) : Finset (Finset ℕ) :=
  (Q F L).filter (fun m => ∀ q ∈ Q F L, m ⊆ q → q ⊆ m)

theorem Mx_subset_Q (F : Finset (Finset ℕ)) (L : Finset ℕ) : Mx F L ⊆ Q F L :=
  Finset.filter_subset _ _

theorem mem_Mx_iff {F : Finset (Finset ℕ)} {L m : Finset ℕ} :
    m ∈ Mx F L ↔ (m ∈ Q F L ∧ ∀ q ∈ Q F L, m ⊆ q → q ⊆ m) := by
  rw [Mx, Finset.mem_filter]

theorem Mx_maximal {F : Finset (Finset ℕ)} {L m q : Finset ℕ} (hm : m ∈ Mx F L)
    (hq : q ∈ Q F L) (hsub : m ⊆ q) : q ⊆ m := (mem_Mx_iff.mp hm).2 q hq hsub

theorem exists_maximal' {F : Finset (Finset ℕ)} {L : Finset ℕ} :
    ∀ (n : ℕ) (p : Finset ℕ), p ∈ Q F L →
      ((Q F L).filter (fun q => p ⊆ q)).card ≤ n → ∃ m ∈ Mx F L, p ⊆ m := by
  intro n
  induction n with
  | zero =>
    intro p hp hc
    have h0 : (Q F L).filter (fun q => p ⊆ q) = ∅ :=
      Finset.card_eq_zero.mp (Nat.le_zero.mp hc)
    have hmem : p ∈ (Q F L).filter (fun q => p ⊆ q) :=
      Finset.mem_filter.mpr ⟨hp, Finset.Subset.rfl⟩
    rw [h0] at hmem
    exact absurd hmem (Finset.notMem_empty p)
  | succ n ih =>
    intro p hp hc
    by_cases hm : p ∈ Mx F L
    · exact ⟨p, hm, Finset.Subset.rfl⟩
    · rw [mem_Mx_iff] at hm
      push Not at hm
      obtain ⟨q, hq, hsub, hback⟩ := hm hp
      have hcard : ((Q F L).filter (fun r => q ⊆ r)).card ≤ n := by
        have h1 : (Q F L).filter (fun r => q ⊆ r) ⊂ (Q F L).filter (fun r => p ⊆ r) := by
          refine ⟨?_, ?_⟩
          · intro r hr
            obtain ⟨hrQ, hrsub⟩ := Finset.mem_filter.mp hr
            exact Finset.mem_filter.mpr ⟨hrQ, hsub.trans hrsub⟩
          · intro hle
            have hmem : p ∈ (Q F L).filter (fun r => q ⊆ r) :=
              hle (Finset.mem_filter.mpr ⟨hp, Finset.Subset.rfl⟩)
            exact hback (Finset.mem_filter.mp hmem).2
        have hlt := Finset.card_lt_card h1
        omega
      obtain ⟨m, hm, hle⟩ := ih q hq hcard
      exact ⟨m, hm, hsub.trans hle⟩

theorem exists_maximal {F : Finset (Finset ℕ)} {L p : Finset ℕ} (hp : p ∈ Q F L) :
    ∃ m ∈ Mx F L, p ⊆ m :=
  exists_maximal' ((Q F L).filter (fun q => p ⊆ q)).card p hp (Nat.le_refl _)

theorem Q_downset {F : Finset (Finset ℕ)} {L : Finset ℕ} : Downset F L (Q F L) :=
  ⟨Finset.Subset.rfl, fun _ _ _ hp _ => hp⟩

/-- A down-set containing all maximal join-irreducibles is the whole poset. -/
theorem downset_eq_Q_of_Mx {F : Finset (Finset ℕ)} {L : Finset ℕ} {I : Finset (Finset ℕ)}
    (hI : Downset F L I) (hsub : Mx F L ⊆ I) : I = Q F L := by
  apply Finset.Subset.antisymm hI.1
  intro p hp
  obtain ⟨m, hm, hle⟩ := exists_maximal hp
  exact hI.2 m (hsub hm) p hp hle

/-- Removing maximal elements keeps a down-set closed. -/
theorem Q_sdiff_Mx_downset {F : Finset (Finset ℕ)} {L : Finset ℕ} {S : Finset (Finset ℕ)}
    (hS : S ⊆ Mx F L) : Downset F L (Q F L \ S) := by
  refine ⟨Finset.sdiff_subset, ?_⟩
  intro q hq p hp hsub
  rw [Finset.mem_sdiff] at hq ⊢
  refine ⟨hp, fun hpS => hq.2 ?_⟩
  have hqp : q ⊆ p := Mx_maximal (hS hpS) hq.1 hsub
  exact (Finset.Subset.antisymm hsub hqp) ▸ hpS

theorem below_union {F : Finset (Finset ℕ)} (hF : UIClosed F) {L : Finset ℕ}
    {A B : Finset ℕ} (hA : A ∈ F) (hB : B ∈ F) :
    below F L (A ∪ B) = below F L A ∪ below F L B := by
  ext q
  rw [mem_below_iff, Finset.mem_union, mem_below_iff, mem_below_iff]
  constructor
  · rintro ⟨hQ, hsub⟩
    rcases Q.prime hF hQ hA hB hsub with h | h
    · exact Or.inl ⟨hQ, h⟩
    · exact Or.inr ⟨hQ, h⟩
  · rintro (⟨hQ, h⟩ | ⟨hQ, h⟩)
    · exact ⟨hQ, h.trans Finset.subset_union_left⟩
    · exact ⟨hQ, h.trans Finset.subset_union_right⟩

theorem below_inter {F : Finset (Finset ℕ)} {L A B : Finset ℕ} :
    below F L (A ∩ B) = below F L A ∩ below F L B := by
  ext q
  rw [mem_below_iff, Finset.mem_inter, mem_below_iff, mem_below_iff]
  exact ⟨fun h => ⟨⟨h.1, h.2.trans Finset.inter_subset_left⟩,
      ⟨h.1, h.2.trans Finset.inter_subset_right⟩⟩,
    fun h => ⟨h.1.1, Finset.subset_inter h.1.2 h.2.2⟩⟩

/-- The Birkhoff image of the full poset is the top. -/
theorem Phi_Q {F : Finset (Finset ℕ)} (hF : UIClosed F) {L U : Finset ℕ} (hL : IsBot F L)
    (hU : IsTop F U) : Phi L (Q F L) = U := by
  have hUQ : below F L U = Q F L := by
    apply Finset.Subset.antisymm
    · intro q hq
      exact (mem_below_iff.mp hq).1
    · intro q hq
      exact mem_below_iff.mpr ⟨hq, hU.2 q (Q.mem hq)⟩
  rw [← hUQ, decomp' hF hL hU.1]

/-- A member containing all maximal join-irreducibles is the top. -/
theorem eq_top_of_Mx_subset {F : Finset (Finset ℕ)} (hF : UIClosed F) {L U : Finset ℕ}
    (hL : IsBot F L) (hU : IsTop F U) {A : Finset ℕ} (hA : A ∈ F)
    (hsub : Mx F L ⊆ below F L A) : A = U := by
  calc A = Phi L (below F L A) := (decomp' hF hL hA).symm
    _ = Phi L (Q F L) := by rw [downset_eq_Q_of_Mx (below_downset hA) hsub]
    _ = U := Phi_Q hF hL hU

/-! ### The direct recurrence bound -/

theorem sum_lt_sum_of_ssubset {ι : Type*} {f : ι → ℕ} {s t : Finset ι} (hsub : s ⊆ t)
    (hne : s ≠ t) (hf : ∀ i ∈ t, 0 < f i) : ∑ i ∈ s, f i < ∑ i ∈ t, f i := by
  have h1 : ∑ i ∈ s, f i ≤ ∑ i ∈ t, f i := Finset.sum_le_sum_of_subset hsub
  have hb : (t \ s).Nonempty := by
    by_contra h
    have h0 : t \ s = ∅ := Finset.not_nonempty_iff_eq_empty.mp h
    exact hne (Finset.Subset.antisymm hsub (Finset.sdiff_eq_empty_iff_subset.mp h0))
  have h2 : ∑ i ∈ s ∪ (t \ s), f i = ∑ i ∈ s, f i + ∑ i ∈ t \ s, f i :=
    Finset.sum_union Finset.disjoint_sdiff
  rw [Finset.union_sdiff_of_subset hsub] at h2
  have h3 : 0 < ∑ i ∈ t \ s, f i :=
    Finset.sum_pos (fun i hi => hf i (Finset.mem_sdiff.mp hi).1) hb
  omega

/-- **The direct (one-sided) recurrence bound.**  If the family `F` (with at least two
members) has its sizes in `T` and its top has size `tmax T`, then `|F| ≤ UBdir UB T`, provided
the bound is already known for all size sets of smaller cardinality. -/
theorem direct_bound {T : Finset ℕ}
    (ih : ∀ T' : Finset ℕ, T'.card < T.card → ∀ G : Finset (Finset ℕ), UIClosed G →
      (∀ A ∈ G, A.card ∈ T') → G.card ≤ UB T')
    {F : Finset (Finset ℕ)} (hF : UIClosed F) {L U : Finset ℕ} (hL : IsBot F L)
    (hU : IsTop F U) (hs : ∀ A ∈ F, A.card ∈ T) (hmax : U.card = tmax T) (_hT : T.Nonempty)
    (h2 : 2 ≤ F.card) : F.card ≤ UBdir UB T := by
  classical
  -- The total weight equation and nontriviality facts.
  have hQcard : L.card + ∑ q ∈ Q F L, w F L q = tmax T := by
    have h := card_Phi hF hL (I := Q F L) Q_downset
    rw [Phi_Q hF hL hU, hmax] at h
    exact h.symm
  have hUne : U ≠ L := by
    intro heq
    obtain ⟨A, hA, hAne⟩ := Finset.exists_mem_ne (by omega : 1 < F.card) L
    have hAL : A ⊆ L := by
      rw [← heq]
      exact hU.2 A hA
    exact hAne (Finset.Subset.antisymm hAL (hL.2 A hA))
  have hQne : (Q F L).Nonempty := by
    have hdiff : (U \ L).Nonempty := by
      by_contra h
      have h0 : U \ L = ∅ := Finset.not_nonempty_iff_eq_empty.mp h
      exact hUne (Finset.Subset.antisymm (Finset.sdiff_eq_empty_iff_subset.mp h0) (hL.2 U hU.1))
    obtain ⟨x, hx⟩ := hdiff
    have hxU : x ∈ U := (Finset.mem_sdiff.mp hx).1
    have hxL : x ∉ L := (Finset.mem_sdiff.mp hx).2
    have hd : Phi L (below F L U) = U := decomp' hF hL hU.1
    unfold Phi at hd
    rw [← hd] at hxU
    rcases Finset.mem_union.mp hxU with h | h
    · exact absurd h hxL
    · obtain ⟨q, hq, -⟩ := Finset.mem_biUnion.mp h
      exact ⟨q, (mem_below_iff.mp hq).1⟩
  obtain ⟨q0, hq0⟩ := hQne
  obtain ⟨m0, hm0, -⟩ := exists_maximal hq0
  -- The weight multiset of the maximal join-irreducibles.
  set M := Mx F L with hMdef
  have hMne : M.Nonempty := ⟨m0, hm0⟩
  have hMQ : M ⊆ Q F L := by
    rw [hMdef]
    exact Mx_subset_Q F L
  obtain ⟨W, hWdef⟩ : ∃ W : Multiset ℕ, W = M.val.map (w F L) := ⟨_, rfl⟩
  have hWsum : W.sum = ∑ m ∈ M, w F L m := by rw [hWdef, sum_map_val]
  have hWle : W.sum ≤ tmax T := by
    rw [hWsum]
    have h1 : ∑ m ∈ M, w F L m ≤ ∑ q ∈ Q F L, w F L q := Finset.sum_le_sum_of_subset hMQ
    omega
  have hWne : W ≠ 0 := by
    intro h0
    have h1 : M.val = 0 := Multiset.map_eq_zero.mp (hWdef ▸ h0)
    exact hMne.ne_empty (Finset.val_eq_zero.mp h1)
  have hWpos : ∀ x ∈ W, 1 ≤ x := by
    intro x hx
    obtain ⟨m, hm, hmW⟩ := Multiset.mem_map.mp (hWdef ▸ hx)
    exact hmW ▸ w_pos hF hL (hMQ hm)
  have hWcv : W ∈ cubeValid T := by
    refine mem_cubeValid_iff.mpr ⟨mem_cands hWpos _ hWle, hWne, hWle, ?_⟩
    intro S hS
    obtain ⟨Sf, hSfM, hSfW⟩ := exists_subset_of_mem_powerset_map M (w F L) (hWdef ▸ hS)
    have hSfQ : Sf ⊆ Q F L := hSfM.trans hMQ
    have hmem : Phi L (Q F L \ Sf) ∈ F := Phi_mem hF hL Finset.sdiff_subset
    have hcard : (Phi L (Q F L \ Sf)).card = L.card + ∑ q ∈ Q F L \ Sf, w F L q :=
      card_Phi hF hL (Q_sdiff_Mx_downset hSfM)
    have hs' := hs _ hmem
    rw [hcard] at hs'
    have hsd := Finset.sum_sdiff (f := w F L) hSfQ
    have hsumS : S.sum = ∑ m ∈ Sf, w F L m := by rw [hSfW, sum_map_val]
    have hle := Finset.sum_le_sum_of_subset (f := w F L) hSfQ
    have heq : tmax T - S.sum = L.card + ∑ q ∈ Q F L \ Sf, w F L q := by
      omega
    rw [heq]
    exact hs'
  -- The fibre decomposition.
  have hpart : F.card = ∑ S ∈ M.powerset,
      (F.filter (fun A => below F L A ∩ M = S)).card :=
    Finset.card_eq_sum_card_fiberwise (f := fun A => below F L A ∩ M) (t := M.powerset)
      (fun A _ => Finset.mem_powerset.mpr Finset.inter_subset_right)
  -- Every fibre other than the top fibre is bounded by the shifted size set.
  have hsub_bound : ∀ S ∈ M.powerset.filter (fun S => S ≠ M),
      (F.filter (fun A => below F L A ∩ M = S)).card ≤ UB (TS T W (S.val.map (w F L))) := by
    intro S hS
    obtain ⟨hSM, hSne⟩ := Finset.mem_filter.mp hS
    have hSMsub : S ⊆ M := Finset.mem_powerset.mp hSM
    have hS'w : (S.val.map (w F L)) ∈ W.powerset := by
      rw [hWdef, multiset_powerset_val]
      exact Multiset.mem_map.mpr ⟨S, Finset.mem_val.mpr hSM, rfl⟩
    have hTScard : (TS T W (S.val.map (w F L))).card < T.card :=
      TS_card_lt_card (mem_cubeValid_iff.mp hWcv) hS'w
    have hFSmem : ∀ A ∈ F.filter (fun A => below F L A ∩ M = S),
        A ∈ F ∧ below F L A ∩ M = S := fun A hA => ⟨(Finset.mem_filter.mp hA).1,
      (Finset.mem_filter.mp hA).2⟩
    have hFS' : ∀ A ∈ F, below F L A ∩ M = S → A ∈ F.filter (fun A => below F L A ∩ M = S) :=
      fun A hA h => Finset.mem_filter.mpr ⟨hA, h⟩
    have hJdown : ∀ A ∈ F.filter (fun A => below F L A ∩ M = S),
        Downset F L (below F L A \ M) := by
      intro A hA
      obtain ⟨hAF, -⟩ := hFSmem A hA
      refine ⟨Finset.sdiff_subset.trans below_subset_Q, ?_⟩
      intro q hq p hp hsub
      rw [Finset.mem_sdiff] at hq ⊢
      refine ⟨(below_downset hAF).2 q hq.1 p hp hsub, ?_⟩
      intro hpM
      have hqp : q ⊆ p := Mx_maximal hpM (below_subset_Q hq.1) hsub
      exact hq.2 ((Finset.Subset.antisymm hsub hqp) ▸ hpM)
    have hSbelow : ∀ A ∈ F.filter (fun A => below F L A ∩ M = S), S ⊆ below F L A := by
      intro A hA
      obtain ⟨-, hAS⟩ := hFSmem A hA
      rw [← hAS]
      exact Finset.inter_subset_left
    have hJshift : ∀ A ∈ F.filter (fun A => below F L A ∩ M = S), ∀ S' ∈ S.powerset,
        Downset F L (below F L A \ M ∪ S') := by
      intro A hA S' hS'
      obtain ⟨hAF, -⟩ := hFSmem A hA
      have hS'M : S' ⊆ M := (Finset.mem_powerset.mp hS').trans hSMsub
      have hS'b : S' ⊆ below F L A := (Finset.mem_powerset.mp hS').trans (hSbelow A hA)
      refine ⟨Finset.union_subset (Finset.sdiff_subset.trans below_subset_Q) (hS'M.trans hMQ), ?_⟩
      intro q hq p hp hsub
      rcases Finset.mem_union.mp hq with hx | hx
      · rw [Finset.mem_sdiff] at hx
        have hqQ : q ∈ Q F L := below_subset_Q hx.1
        refine Finset.mem_union.mpr (Or.inl (Finset.mem_sdiff.mpr
          ⟨(below_downset hAF).2 q hx.1 p hp hsub, ?_⟩))
        intro hpM
        have hqp : q ⊆ p := Mx_maximal hpM hqQ hsub
        exact hx.2 ((Finset.Subset.antisymm hsub hqp) ▸ hpM)
      · by_cases hpM : p ∈ M
        · have hqp : q ⊆ p := Mx_maximal hpM (hMQ (hS'M hx)) hsub
          exact Finset.mem_union.mpr (Or.inr ((Finset.Subset.antisymm hsub hqp) ▸ hx))
        · exact Finset.mem_union.mpr (Or.inl (Finset.mem_sdiff.mpr
            ⟨(below_downset hAF).2 q (hS'b hx) p hp hsub, hpM⟩))
    have hinj : ∀ A ∈ F.filter (fun A => below F L A ∩ M = S),
        ∀ B ∈ F.filter (fun A => below F L A ∩ M = S),
        Phi L (below F L A \ M) = Phi L (below F L B \ M) → A = B := by
      intro A hA B hB heq
      have hJeq : below F L A \ M = below F L B \ M :=
        Phi_inj hF hL (hJdown A hA) (hJdown B hB) heq
      have hbA : below F L A = (below F L A \ M) ∪ S := by
        rw [← (hFSmem A hA).2]
        exact (Finset.sdiff_union_inter _ _).symm
      have hbB : below F L B = (below F L B \ M) ∪ S := by
        rw [← (hFSmem B hB).2]
        exact (Finset.sdiff_union_inter _ _).symm
      calc A = Phi L (below F L A) := (decomp' hF hL (hFSmem A hA).1).symm
        _ = Phi L (below F L B) := by rw [hbA, hbB, hJeq]
        _ = B := decomp' hF hL (hFSmem B hB).1
    have hGmem : ∀ X ∈ (F.filter (fun A => below F L A ∩ M = S)).image
        (fun A => Phi L (below F L A \ M)),
        ∃ A ∈ F.filter (fun A => below F L A ∩ M = S), Phi L (below F L A \ M) = X := by
      intro X hX
      obtain ⟨A, hA, hAeq⟩ := Finset.mem_image.mp hX
      exact ⟨A, hA, hAeq⟩
    have hGclosed : UIClosed ((F.filter (fun A => below F L A ∩ M = S)).image
        (fun A => Phi L (below F L A \ M))) := by
      intro X hX Y hY
      obtain ⟨A, hA, rfl⟩ := hGmem X hX
      obtain ⟨B, hB, rfl⟩ := hGmem Y hY
      obtain ⟨hAF, hAS⟩ := hFSmem A hA
      obtain ⟨hBF, hBS⟩ := hFSmem B hB
      have hbU : below F L (A ∪ B) = below F L A ∪ below F L B := below_union hF hAF hBF
      have himU : below F L (A ∪ B) ∩ M = S := by
        ext x
        rw [hbU]
        constructor
        · intro hx
          obtain ⟨h1, h3⟩ := Finset.mem_inter.mp hx
          rcases Finset.mem_union.mp h1 with h1 | h1
          · have hx' : x ∈ below F L A ∩ M := Finset.mem_inter.mpr ⟨h1, h3⟩
            rw [hAS] at hx'
            exact hx'
          · have hx' : x ∈ below F L B ∩ M := Finset.mem_inter.mpr ⟨h1, h3⟩
            rw [hBS] at hx'
            exact hx'
        · intro hx
          have hA' : x ∈ below F L A ∩ M := by rw [hAS]; exact hx
          have hB' : x ∈ below F L B ∩ M := by rw [hBS]; exact hx
          exact Finset.mem_inter.mpr ⟨Finset.mem_union.mpr (Or.inl (Finset.mem_inter.mp hA').1),
            (Finset.mem_inter.mp hA').2⟩
      have hJU : below F L (A ∪ B) \ M = (below F L A \ M) ∪ (below F L B \ M) := by
        rw [hbU]
        ext x
        simp only [Finset.mem_sdiff, Finset.mem_union]
        tauto
      have hAB : A ∪ B ∈ F.filter (fun A => below F L A ∩ M = S) :=
        hFS' _ (hF.union_mem hAF hBF) himU
      have hUmem : Phi L (below F L A \ M) ∪ Phi L (below F L B \ M) ∈
          (F.filter (fun A => below F L A ∩ M = S)).image
            (fun A => Phi L (below F L A \ M)) := by
        refine Finset.mem_image.mpr ⟨A ∪ B, hAB, ?_⟩
        symm
        rw [← Phi_union, hJU]
      have hbI : below F L (A ∩ B) = below F L A ∩ below F L B := below_inter
      have himI : below F L (A ∩ B) ∩ M = S := by
        ext x
        rw [hbI]
        constructor
        · intro hx
          obtain ⟨h12, h3⟩ := Finset.mem_inter.mp hx
          obtain ⟨h1, h2⟩ := Finset.mem_inter.mp h12
          have hx' : x ∈ below F L A ∩ M := Finset.mem_inter.mpr ⟨h1, h3⟩
          rw [hAS] at hx'
          exact hx'
        · intro hx
          have hA' : x ∈ below F L A ∩ M := by rw [hAS]; exact hx
          have hB' : x ∈ below F L B ∩ M := by rw [hBS]; exact hx
          exact Finset.mem_inter.mpr ⟨Finset.mem_inter.mpr ⟨(Finset.mem_inter.mp hA').1,
            (Finset.mem_inter.mp hB').1⟩, (Finset.mem_inter.mp hA').2⟩
      have hJI : below F L (A ∩ B) \ M = (below F L A \ M) ∩ (below F L B \ M) := by
        rw [hbI]
        ext x
        simp only [Finset.mem_sdiff, Finset.mem_inter]
        constructor
        · rintro ⟨⟨h1, h2⟩, h3⟩
          exact ⟨⟨h1, h3⟩, ⟨h2, h3⟩⟩
        · rintro ⟨⟨h1, h3⟩, ⟨h2, h3'⟩⟩
          exact ⟨⟨h1, h2⟩, h3⟩
      have hAI : A ∩ B ∈ F.filter (fun A => below F L A ∩ M = S) :=
        hFS' _ (hF.inter_mem hAF hBF) himI
      have hImem : Phi L (below F L A \ M) ∩ Phi L (below F L B \ M) ∈
          (F.filter (fun A => below F L A ∩ M = S)).image
            (fun A => Phi L (below F L A \ M)) := by
        refine Finset.mem_image.mpr ⟨A ∩ B, hAI, ?_⟩
        symm
        rw [Phi_inter hF hL (hJdown A hA) (hJdown B hB), hJI]
      exact ⟨hUmem, hImem⟩
    have hGsizes : ∀ X ∈ (F.filter (fun A => below F L A ∩ M = S)).image
        (fun A => Phi L (below F L A \ M)), X.card ∈ TS T W (S.val.map (w F L)) := by
      intro X hX
      obtain ⟨A, hA, hAeq⟩ := hGmem X hX
      obtain ⟨hAF, -⟩ := hFSmem A hA
      rw [mem_TS_iff, ← hAeq]
      have hXA : Phi L (below F L A \ M) ∈ F :=
        Phi_mem hF hL (Finset.sdiff_subset.trans below_subset_Q)
      have hXcard : (Phi L (below F L A \ M)).card = L.card + ∑ q ∈ below F L A \ M, w F L q :=
        card_Phi hF hL (hJdown A hA)
      refine ⟨hs _ hXA, ?_, ?_⟩
      · rw [hXcard, hWsum]
        have h1 : ∑ q ∈ below F L A \ M, w F L q ≤ ∑ q ∈ Q F L \ M, w F L q :=
          Finset.sum_le_sum_of_subset (f := w F L)
            (Finset.sdiff_subset_sdiff (below_subset_Q (F := F) (L := L) (A := A)) Finset.Subset.rfl)
        have hsd := Finset.sum_sdiff (f := w F L) hMQ
        have hWsumQ : W.sum = ∑ m ∈ M, w F L m := hWsum
        omega
      · intro S' hS'
        obtain ⟨S'f, hS'fS, hS'fW⟩ := exists_subset_of_mem_powerset_map S (w F L) hS'
        have hmem : Phi L (below F L A \ M ∪ S'f) ∈ F :=
          Phi_mem hF hL (Finset.union_subset (Finset.sdiff_subset.trans below_subset_Q)
            ((hS'fS.trans hSMsub).trans hMQ))
        have hdisj : Disjoint (below F L A \ M) S'f := by
          rw [Finset.disjoint_left]
          intro a ha1 ha2
          exact (Finset.mem_sdiff.mp ha1).2 (hSMsub (hS'fS ha2))
        have hcard : (Phi L (below F L A \ M ∪ S'f)).card =
            L.card + (∑ q ∈ below F L A \ M, w F L q + ∑ m ∈ S'f, w F L m) := by
          rw [card_Phi hF hL (hJshift A hA S'f (Finset.mem_powerset.mpr hS'fS)),
            Finset.sum_union hdisj]
        have hsum : S'.sum = ∑ m ∈ S'f, w F L m := by rw [← sum_map_val, hS'fW]
        have hs2 := hs _ hmem
        rw [hcard] at hs2
        rw [hXcard, hsum, Nat.add_assoc]
        exact hs2
    have hGcard : ((F.filter (fun A => below F L A ∩ M = S)).image
        (fun A => Phi L (below F L A \ M))).card =
        (F.filter (fun A => below F L A ∩ M = S)).card :=
      Finset.card_image_of_injOn (fun A hA B hB heq => hinj A hA B hB heq)
    rw [← hGcard]
    exact ih _ hTScard _ hGclosed hGsizes
  -- The top fibre is a singleton.
  have hfibreM : F.filter (fun A => below F L A ∩ M = M) = {U} := by
    ext A
    rw [Finset.mem_filter, Finset.mem_singleton]
    constructor
    · intro h
      obtain ⟨hAF, hAS⟩ := h
      exact eq_top_of_Mx_subset hF hL hU hAF (Finset.inter_eq_right.mp hAS)
    · intro h
      rw [h]
      refine ⟨hU.1, Finset.inter_eq_right.mpr ?_⟩
      intro m hm
      exact mem_below_iff.mpr ⟨hMQ hm, hU.2 _ (Q.mem (hMQ hm))⟩
  have hpart2 : F.card = 1 + ∑ S ∈ M.powerset.filter (fun S => S ≠ M),
      (F.filter (fun A => below F L A ∩ M = S)).card := by
    have hins : M.powerset = insert M (M.powerset.erase M) :=
      (Finset.insert_erase (Finset.mem_powerset.mpr Finset.Subset.rfl)).symm
    have hnot : M ∉ M.powerset.erase M := fun h => (Finset.mem_erase.mp h).1 rfl
    rw [hpart, hins, Finset.sum_insert hnot, hfibreM, Finset.card_singleton]
    rw [Finset.filter_ne', Finset.erase_insert hnot]
  -- The sum over the fibres is the inner sum of `UBdir` at `W`.
  have hsumUB : 1 + ∑ S ∈ M.powerset.filter (fun S => S ≠ M),
      UB (TS T W (S.val.map (w F L))) ≤ UBdir UB T := by
    have hle := le_UBdir_of_mem hWcv UB
    refine le_trans (Nat.add_le_add_left ?_ 1) hle
    have h1 : W.powerset = M.powerset.val.map (Multiset.map (w F L) ∘ Finset.val) := by
      rw [hWdef]
      exact multiset_powerset_val M (w F L)
    have h2 : W.powerset.filter (fun S => S ≠ W) =
        ((M.powerset.val).filter (fun t => Multiset.map (w F L) t.val ≠ W)).map
          (Multiset.map (w F L) ∘ Finset.val) := by
      rw [h1, Multiset.filter_map]
      rfl
    have hiff : ∀ t ∈ M.powerset, (t ≠ M) ↔ (Multiset.map (w F L) t.val ≠ W) := by
      intro t ht
      have hsub := Finset.mem_powerset.mp ht
      constructor
      · intro hne heq
        have hlt : ∑ m ∈ t, w F L m < ∑ m ∈ M, w F L m := by
          refine sum_lt_sum_of_ssubset hsub hne ?_
          intro m hm
          have hw := w_pos hF hL (hMQ hm)
          omega
        have hsum_t : (Multiset.map (w F L) t.val).sum = ∑ m ∈ t, w F L m := sum_map_val t _
        rw [heq, hWsum] at hsum_t
        omega
      · intro heq hne
        refine heq ?_
        rw [hne]
        exact hWdef.symm
    have h3 : (M.powerset.filter (fun t => t ≠ M)).val =
        (M.powerset.val).filter (fun t => Multiset.map (w F L) t.val ≠ W) := by
      rw [← Finset.filter_val]
      exact congrArg Finset.val (Finset.filter_congr hiff)
    have h4 : ((M.powerset.filter (fun t => t ≠ M)).val.map
        (fun t => UB (TS T W (Multiset.map (w F L) t.val)))).sum =
        ∑ S ∈ M.powerset.filter (fun t => t ≠ M), UB (TS T W (S.val.map (w F L))) := rfl
    rw [h2, ← h3, Multiset.map_map]
    exact h4.symm.le
  rw [hpart2]
  have hsumle : ∑ S ∈ M.powerset.filter (fun S => S ≠ M),
      (F.filter (fun A => below F L A ∩ M = S)).card ≤
      ∑ S ∈ M.powerset.filter (fun S => S ≠ M), UB (TS T W (S.val.map (w F L))) :=
    Finset.sum_le_sum (fun S hS => hsub_bound S hS)
  omega

/-! ### The main theorem -/

/-- The complement family `X \ A` of a u/i-closed family is u/i-closed. -/
theorem UIClosed.sdiff {F : Finset (Finset ℕ)} (hF : UIClosed F) (X : Finset ℕ) :
    UIClosed (F.image fun A => X \ A) := by
  intro P hP Q hQ
  obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp hP
  obtain ⟨B, hB, rfl⟩ := Finset.mem_image.mp hQ
  constructor
  · refine Finset.mem_image.mpr ⟨A ∩ B, (hF hA hB).2, ?_⟩
    ext x
    simp only [Finset.mem_sdiff, Finset.mem_inter, Finset.mem_union]
    tauto
  · refine Finset.mem_image.mpr ⟨A ∪ B, (hF hA hB).1, ?_⟩
    ext x
    simp only [Finset.mem_sdiff, Finset.mem_inter, Finset.mem_union]
    tauto

/-- Extension: any family with sizes in `T` sits inside a u/i-closed family (still with sizes
in `T`) whose bottom has size `min T` and whose top has size `tmax T`. -/
theorem exists_extension (T : Finset ℕ) (hT : T.Nonempty) (F : Finset (Finset ℕ))
    (hF : UIClosed F) (hs : ∀ A ∈ F, A.card ∈ T) :
    ∃ (F' : Finset (Finset ℕ)) (L U : Finset ℕ),
      F ⊆ F' ∧ UIClosed F' ∧ (∀ A ∈ F', A.card ∈ T) ∧ IsBot F' L ∧ IsTop F' U ∧
      U.card = tmax T ∧ L.card = T.min' hT := by
  classical
  have hmin : T.min' hT ≤ tmax T := Finset.min'_le T _ (tmax_mem hT)
  have hminmem : T.min' hT ∈ T := Finset.min'_mem T hT
  have hmaxmem : tmax T ∈ T := tmax_mem hT
  by_cases hFne : F.Nonempty
  · obtain ⟨Lb, hLbF, hLbsub⟩ := exists_bot hF hFne
    obtain ⟨Ub, hUbF, hUbsub⟩ := exists_top hF hFne
    have hUcard : Ub.card ≤ tmax T := le_tmax (hs Ub hUbF)
    have hLcard : T.min' hT ≤ Lb.card := Finset.min'_le T _ (hs Lb hLbF)
    obtain ⟨L', hL'Lb, hL'card⟩ := Finset.exists_subset_card_eq (n := T.min' hT) (s := Lb) hLcard
    -- fresh elements
    have hfresh : Disjoint Ub (Finset.Ico (Ub.sup id + 1) (Ub.sup id + 1 + (tmax T - Ub.card))) := by
      rw [Finset.disjoint_left]
      intro x hx hxI
      have h1 : x ≤ Ub.sup id := Finset.le_sup (f := id) hx
      have h2 : Ub.sup id + 1 ≤ x := (Finset.mem_Ico.mp hxI).1
      omega
    set Y := Ub ∪ Finset.Ico (Ub.sup id + 1) (Ub.sup id + 1 + (tmax T - Ub.card)) with hY
    have hYcard : Y.card = tmax T := by
      rw [hY, Finset.card_union_of_disjoint hfresh, Nat.card_Ico]
      omega
    have hYsub : ∀ A ∈ F, A ⊆ Y := fun A hA => (hUbsub A hA).trans Finset.subset_union_left
    have hmem : ∀ X ∈ insert Y (insert L' F), X ∈ F ∨ X = L' ∨ X = Y := by
      intro X hX
      rcases Finset.mem_insert.mp hX with h | h
      · exact Or.inr (Or.inr h)
      · rcases Finset.mem_insert.mp h with h | h
        · exact Or.inr (Or.inl h)
        · exact Or.inl h
    have hL'sub : ∀ X ∈ insert Y (insert L' F), L' ⊆ X := by
      intro X hX
      rcases hmem X hX with h | h | h
      · exact hL'Lb.trans (hLbsub X h)
      · rw [h]
      · rw [h]
        exact (hL'Lb.trans (hLbsub Ub hUbF)).trans Finset.subset_union_left
    have hXsub : ∀ X ∈ insert Y (insert L' F), X ⊆ Y := by
      intro X hX
      rcases hmem X hX with h | h | h
      · exact hYsub X h
      · rw [h]
        exact (hL'Lb.trans (hLbsub Ub hUbF)).trans Finset.subset_union_left
      · rw [h]
    refine ⟨insert Y (insert L' F), L', Y,
      Finset.Subset.trans (Finset.subset_insert L' F) (Finset.subset_insert Y (insert L' F)),
      ?_, ?_, ⟨Finset.mem_insert_of_mem (Finset.mem_insert_self L' F), hL'sub⟩,
      ⟨Finset.mem_insert_self Y _, hXsub⟩, hYcard, hL'card⟩
    · intro A hA B hB
      constructor
      · by_cases hAY : A = Y
        · have hBA : B ⊆ A := by
            rw [hAY]
            exact hXsub B hB
          rw [Finset.union_eq_left.mpr hBA]
          exact hA
        · by_cases hBY : B = Y
          · have hAB : A ⊆ B := by
              rw [hBY]
              exact hXsub A hA
            rw [Finset.union_eq_right.mpr hAB]
            exact hB
          · have hA' : A ∈ insert L' F := (Finset.mem_insert.mp hA).resolve_left hAY
            have hB' : B ∈ insert L' F := (Finset.mem_insert.mp hB).resolve_left hBY
            by_cases hAL : A = L'
            · have hAB : A ⊆ B := by
                rw [hAL]
                exact hL'sub B hB
              rw [Finset.union_eq_right.mpr hAB]
              exact hB
            · by_cases hBL : B = L'
              · have hBA : B ⊆ A := by
                  rw [hBL]
                  exact hL'sub A hA
                rw [Finset.union_eq_left.mpr hBA]
                exact hA
              · have hAF : A ∈ F := (Finset.mem_insert.mp hA').resolve_left hAL
                have hBF : B ∈ F := (Finset.mem_insert.mp hB').resolve_left hBL
                exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (hF hAF hBF).1)
      · by_cases hAY : A = Y
        · have hBA : B ⊆ A := by
            rw [hAY]
            exact hXsub B hB
          rw [Finset.inter_eq_right.mpr hBA]
          exact hB
        · by_cases hBY : B = Y
          · have hAB : A ⊆ B := by
              rw [hBY]
              exact hXsub A hA
            rw [Finset.inter_eq_left.mpr hAB]
            exact hA
          · have hA' : A ∈ insert L' F := (Finset.mem_insert.mp hA).resolve_left hAY
            have hB' : B ∈ insert L' F := (Finset.mem_insert.mp hB).resolve_left hBY
            by_cases hAL : A = L'
            · have hAB : A ⊆ B := by
                rw [hAL]
                exact hL'sub B hB
              rw [Finset.inter_eq_left.mpr hAB, hAL]
              exact Finset.mem_insert_of_mem (Finset.mem_insert_self L' F)
            · by_cases hBL : B = L'
              · have hBA : B ⊆ A := by
                  rw [hBL]
                  exact hL'sub A hA
                rw [Finset.inter_eq_right.mpr hBA, hBL]
                exact Finset.mem_insert_of_mem (Finset.mem_insert_self L' F)
              · have hAF : A ∈ F := (Finset.mem_insert.mp hA').resolve_left hAL
                have hBF : B ∈ F := (Finset.mem_insert.mp hB').resolve_left hBL
                exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (hF hAF hBF).2)
    · intro A hA
      rcases hmem A hA with h | h | h
      · exact hs A h
      · rw [h, hL'card]
        exact hminmem
      · rw [h, hYcard]
        exact hmaxmem
  · have hF0 : F = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun A hA => hFne ⟨A, hA⟩
    subst hF0
    have hsub : Finset.range (T.min' hT) ⊆ Finset.range (tmax T) := Finset.range_subset_range.mpr hmin
    refine ⟨{Finset.range (T.min' hT), Finset.range (tmax T)}, Finset.range (T.min' hT),
      Finset.range (tmax T), by simp, ?_, ?_, ⟨by simp, fun X hX => ?_⟩,
      ⟨by simp, fun X hX => ?_⟩, by simp, by simp⟩
    · intro A hA B hB
      simp only [Finset.mem_insert, Finset.mem_singleton] at hA hB
      rcases hA with rfl | rfl <;> rcases hB with rfl | rfl <;>
        simp [Finset.union_eq_left.mpr hsub, Finset.union_eq_right.mpr hsub,
          Finset.inter_eq_left.mpr hsub, Finset.inter_eq_right.mpr hsub]
    · intro A hA
      simp only [Finset.mem_insert, Finset.mem_singleton] at hA
      rcases hA with rfl | rfl <;> simp [hminmem, hmaxmem]
    · simp only [Finset.mem_insert, Finset.mem_singleton] at hX
      rcases hX with rfl | rfl
      · exact Finset.Subset.rfl
      · exact hsub
    · simp only [Finset.mem_insert, Finset.mem_singleton] at hX
      rcases hX with rfl | rfl
      · exact hsub
      · exact Finset.Subset.rfl

/-- The main induction on `|T|`. -/
theorem main_aux : ∀ (n : ℕ) (T : Finset ℕ), T.card ≤ n → ∀ F : Finset (Finset ℕ),
    UIClosed F → (∀ A ∈ F, A.card ∈ T) → F.card ≤ UB T := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro T hTn F hF hs
    by_cases hne : T.Nonempty
    · obtain ⟨F', L, U, hFF', hF', hs', hL, hU, hUcard, hLcard⟩ := exists_extension T hne F hF hs
      have ih' : ∀ T' : Finset ℕ, T'.card < T.card → ∀ G : Finset (Finset ℕ), UIClosed G →
          (∀ A ∈ G, A.card ∈ T') → G.card ≤ UB T' :=
        fun T' hT' => ih T'.card (by omega) T' (Nat.le_refl _)
      by_cases h2 : 2 ≤ F'.card
      · have hT2 : 2 ≤ T.card := by
          by_contra hc
          have hc1 : T.card ≤ 1 := by omega
          rw [Finset.card_le_one] at hc1
          have hcard1 : F'.card ≤ 1 := by
            rw [Finset.card_le_one]
            intro A hA B hB
            have hAU : A ∪ B ∈ F' := (hF' hA hB).1
            have hAB : (A ∪ B).card = A.card := hc1 _ (hs' _ hAU) _ (hs' A hA)
            have hBA : A ∪ B = A :=
              (Finset.eq_of_subset_of_card_le Finset.subset_union_left (by rw [hAB])).symm
            have hBA' : B ⊆ A := by
              rw [← hBA]
              exact Finset.subset_union_right
            have hBA'' : B = A :=
              Finset.eq_of_subset_of_card_le hBA' (by rw [hc1 _ (hs' A hA) _ (hs' B hB)])
            exact hBA''.symm
          omega
        have hb1 : F'.card ≤ UBdir UB T := direct_bound ih' hF' hL hU hs' hUcard hne h2
        -- the complement family, with sizes in the reflected set
        have hT'ne : (reflect T).Nonempty := Finset.image_nonempty.mpr hne
        have hminmax : tmax (reflect T) = tmax T - T.min' hne := tmax_reflect hne
        have hFc : UIClosed (F'.image fun A => U \ A) := hF'.sdiff U
        have hFccard : (F'.image fun A => U \ A).card = F'.card :=
          Finset.card_image_of_injOn fun A hA B hB hab => by
            have key : ∀ P ∈ F', U \ (U \ P) = P := by
              intro P hP
              ext x
              by_cases hxP : x ∈ P
              · simp [hxP, hU.2 P hP hxP]
              · simp [hxP]
            have h3 : U \ (U \ A) = U \ (U \ B) := by rw [hab]
            rw [key A hA, key B hB] at h3
            exact h3
        have hFcsizes : ∀ X ∈ F'.image fun A => U \ A, X.card ∈ reflect T := by
          intro X hX
          obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp hX
          rw [Finset.card_sdiff, Finset.inter_eq_left.mpr (hU.2 A hA), hUcard]
          exact Finset.mem_image.mpr ⟨A.card, hs' A hA, rfl⟩
        have hUc : (U \ L).card = tmax (reflect T) := by
          rw [Finset.card_sdiff, Finset.inter_eq_left.mpr (hL.2 U hU.1), hUcard, hminmax, hLcard]
        have hFctop : IsTop (F'.image fun A => U \ A) (U \ L) := by
          refine ⟨Finset.mem_image.mpr ⟨L, hL.1, rfl⟩, ?_⟩
          intro X hX
          obtain ⟨A, hA, rfl⟩ := Finset.mem_image.mp hX
          exact Finset.sdiff_subset_sdiff Finset.Subset.rfl (hL.2 A hA)
        have ih'' : ∀ T' : Finset ℕ, T'.card < (reflect T).card → ∀ G : Finset (Finset ℕ),
            UIClosed G → (∀ A ∈ G, A.card ∈ T') → G.card ≤ UB T' :=
          fun T' hT' => ih T'.card (by rw [card_reflect] at hT'; omega) T' (Nat.le_refl _)
        have hb2 : (F'.image fun A => U \ A).card ≤ UBdir UB (reflect T) :=
          direct_bound ih'' hFc
            ⟨Finset.mem_image.mpr ⟨U, hU.1, rfl⟩, fun X _ => by
              rw [Finset.sdiff_self]; exact Finset.empty_subset X⟩
            hFctop hFcsizes hUc hT'ne (by rw [hFccard]; exact h2)
        have hb1' : (F'.image fun A => U \ A).card ≤ UBdir UB T := by
          rw [hFccard]
          exact hb1
        have hcomb : F'.card ≤ min (UBdir UB T) (UBdir UB (reflect T)) := by
          rw [← hFccard]
          exact le_min hb1' hb2
        rw [← UB_rec hT2] at hcomb
        exact (Finset.card_le_card hFF').trans hcomb
      · exact (Finset.card_le_card hFF').trans (le_trans (by omega) (UB_pos hne))
    · have hT0 : T = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun t ht => hne ⟨t, ht⟩
      subst hT0
      have hF0 : F = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun A hA =>
        absurd (hs A hA) (Finset.notMem_empty A.card)
      subst hF0
      rw [UB_empty]
      simp

/-- **The complete maximal-antichain upper bound theorem**: for every finite size set `T`
and every finite union/intersection-closed family `F` whose member cardinalities lie in `T`,
`|F| ≤ UB T`. -/
theorem ub_main_thm (T : Finset ℕ) (F : Finset (Finset ℕ)) (hF : UIClosed F)
    (hs : ∀ A ∈ F, A.card ∈ T) : F.card ≤ UB T :=
  main_aux T.card T (Nat.le_refl _) F hF hs

end Erdos1183
