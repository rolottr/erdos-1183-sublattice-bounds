module

public import Mathlib

public import Erdos1183.Birkhoff

/-!
# The complete maximal-antichain upper bound `UB T`

For a finite size set `T` with maximum `tmax`, a *cube-valid weight multiset* is a nonempty
multiset `W` of positive integers with `∑ W ≤ tmax` and `tmax - ∑ S ∈ T` for every
sub-multiset `S ⊆ W`.  For such `W` and a sub-multiset `S ⊆ W` the shifted size set is

`TS T W S = {s ∈ T | s + ∑ W ≤ tmax and s + ∑ S' ∈ T for every sub-multiset S' ⊆ S}`,

and the one-sided bound functional is the maximum over cube-valid `W` of

`UBdir ub T W = 1 + ∑_{S ⊊ W} ub (TS T W S)`,

where the sum runs over the sub-multisets of `W` *with multiplicity* (the number of subsets of
the set of maximal join-irreducibles with weight multiset `S`).  The two-sided bound is
`UB T = min (UBdir T) (UBdir (reflect T))` with `reflect T = {tmax - t | t ∈ T}`, defined by
recursion on `T.card` (here as a fuelled recursion whose value is independent of the fuel).
-/

@[expose] public section

namespace Erdos1183

/-! ### Candidates: multisets of positive integers with bounded sum -/

/-- All multisets of positive integers whose sum is at most `n` (the empty multiset included). -/
def cands : ℕ → Finset (Multiset ℕ)
  | 0 => {0}
  | n + 1 =>
    insert 0 ((Finset.range (n + 1)).biUnion fun d => (cands (n - d)).image (Multiset.cons (d + 1)))

theorem cands_sum_le : ∀ (n : ℕ) {W : Multiset ℕ}, W ∈ cands n → W.sum ≤ n := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero =>
      intro W hW
      simp only [cands, Finset.mem_singleton] at hW
      subst hW
      simp
    | succ n =>
      intro W hW
      rw [cands] at hW
      rcases Finset.mem_insert.mp hW with h | h
      · simp [h]
      · obtain ⟨d, hd, hdW⟩ := Finset.mem_biUnion.mp h
        obtain ⟨W', hW', hW'eq⟩ := Finset.mem_image.mp hdW
        have hdle : d ≤ n := by simpa using (Finset.mem_range.mp hd)
        have hsum := ih (n - d) (by omega) hW'
        subst hW'eq
        simp only [Multiset.sum_cons]
        omega

theorem cands_pos : ∀ (n : ℕ) {W : Multiset ℕ}, W ∈ cands n → ∀ x ∈ W, 1 ≤ x := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero =>
      intro W hW
      simp only [cands, Finset.mem_singleton] at hW
      subst hW
      simp
    | succ n =>
      intro W hW x hx
      rw [cands] at hW
      rcases Finset.mem_insert.mp hW with h | h
      · simp [h] at hx
      · obtain ⟨d, hd, hdW⟩ := Finset.mem_biUnion.mp h
        obtain ⟨W', hW', hW'eq⟩ := Finset.mem_image.mp hdW
        have hdle : d ≤ n := by simpa using (Finset.mem_range.mp hd)
        subst hW'eq
        rcases Multiset.mem_cons.mp hx with h | h
        · omega
        · exact ih (n - d) (by omega) hW' x h

theorem mem_cands {W : Multiset ℕ} (hpos : ∀ x ∈ W, 1 ≤ x) : ∀ n : ℕ, W.sum ≤ n → W ∈ cands n := by
  induction W using Multiset.induction_on with
  | empty =>
    intro n _
    cases n with
    | zero => simp [cands]
    | succ n => simp [cands]
  | cons a W' ih =>
    intro n hsum
    have ha : 1 ≤ a := hpos a (Multiset.mem_cons_self a W')
    simp only [Multiset.sum_cons] at hsum
    obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    have hmem : W' ∈ cands (n - (a - 1)) :=
      ih (fun x hx => hpos x (Multiset.mem_cons_of_mem hx)) (n - (a - 1)) (by omega)
    rw [cands]
    have hc : Multiset.cons (a - 1 + 1) W' = Multiset.cons a W' := by rw [Nat.sub_add_cancel ha]
    have hmem2 : (a ::ₘ W') ∈ (Finset.range (n + 1)).biUnion
        (fun d => (cands (n - d)).image (Multiset.cons (d + 1))) :=
      Finset.mem_biUnion.mpr ⟨a - 1, Finset.mem_range.mpr (by omega),
        Finset.mem_image.mpr ⟨W', hmem, hc⟩⟩
    exact Finset.mem_insert_of_mem hmem2

/-! ### Size sets -/

/-- The maximum of `T` (zero for the empty set). -/
def tmax (T : Finset ℕ) : ℕ := T.sup id

theorem le_tmax {T : Finset ℕ} {t : ℕ} (ht : t ∈ T) : t ≤ tmax T :=
  Finset.le_sup (f := id) ht

theorem tmax_le {T : Finset ℕ} {c : ℕ} (h : ∀ t ∈ T, t ≤ c) : tmax T ≤ c :=
  Finset.sup_le h

theorem tmax_mem {T : Finset ℕ} (hT : T.Nonempty) : tmax T ∈ T := by
  have h1 : T.sup id ≤ T.max' hT := Finset.sup_le_iff.mpr fun t ht => Finset.le_max' T t ht
  have h2 : T.max' hT ≤ T.sup id := (Finset.max'_le_iff _ hT).mpr fun t ht => Finset.le_sup (f := id) ht
  have h3 : tmax T = T.max' hT := Nat.le_antisymm h1 h2
  rw [h3]
  exact Finset.max'_mem T hT

theorem exists_lt_tmax {T : Finset ℕ} (hT : 2 ≤ T.card) : ∃ b ∈ T, b < tmax T := by
  have hne : T.Nonempty := Finset.card_pos.mp (by omega)
  have hm := tmax_mem hne
  have herase : (T.erase (tmax T)).Nonempty :=
    Finset.card_pos.mp (by rw [Finset.card_erase_of_mem hm]; omega)
  obtain ⟨b, hb⟩ := herase
  exact ⟨b, Finset.mem_of_mem_erase hb,
    lt_of_le_of_ne (le_tmax (Finset.mem_of_mem_erase hb)) (Finset.mem_erase.mp hb).1⟩

/-- The reflection of `T` about its maximum. -/
def reflect (T : Finset ℕ) : Finset ℕ := T.image (fun t => tmax T - t)

theorem card_reflect (T : Finset ℕ) : (reflect T).card = T.card := by
  unfold reflect
  rw [Finset.card_image_of_injOn]
  intro a ha b hb hab
  have h1 := le_tmax ha
  have h2 := le_tmax hb
  have hab' : tmax T - a = tmax T - b := hab
  omega

theorem tmax_reflect {T : Finset ℕ} (hT : T.Nonempty) :
    tmax (reflect T) = tmax T - T.min' hT := by
  apply Nat.le_antisymm
  · rw [tmax, Finset.sup_le_iff]
    intro s hs
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hs
    show tmax T - t ≤ tmax T - T.min' hT
    exact Nat.sub_le_sub_left (Finset.min'_le T t ht) (tmax T)
  · show tmax T - T.min' hT ≤ (reflect T).sup id
    exact Finset.le_sup (f := id) (Finset.mem_image.mpr ⟨T.min' hT, Finset.min'_mem T hT, rfl⟩)

/-! ### Shifted size sets -/

/-- The shifted size set: sizes `s` such that `s + ∑ W ≤ tmax` and all shifts `s + ∑ S'`
(`S'` a sub-multiset of `S`) stay in `T`. -/
def TS (T : Finset ℕ) (W S : Multiset ℕ) : Finset ℕ :=
  T.filter (fun s => s + W.sum ≤ tmax T ∧ ∀ S' ∈ S.powerset, s + S'.sum ∈ T)

theorem TS_subset (T : Finset ℕ) (W S : Multiset ℕ) : TS T W S ⊆ T := Finset.filter_subset _ _

theorem mem_TS_iff {T : Finset ℕ} {W S : Multiset ℕ} {s : ℕ} :
    s ∈ TS T W S ↔ (s ∈ T ∧ s + W.sum ≤ tmax T ∧ ∀ S' ∈ S.powerset, s + S'.sum ∈ T) := by
  unfold TS
  exact Finset.mem_filter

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

theorem mem_cubeValid_iff {T : Finset ℕ} {W : Multiset ℕ} :
    W ∈ cubeValid T ↔ CubeValid T W := by
  constructor
  · intro h
    exact (Finset.mem_filter.mp h).2
  · intro h
    exact (Finset.mem_filter (p := CubeValid T) (s := cands (tmax T))).mpr ⟨h.1, h⟩

theorem CubeValid.pos {T : Finset ℕ} {W : Multiset ℕ} (hW : CubeValid T W) {x : ℕ} (hx : x ∈ W) :
    1 ≤ x := cands_pos _ hW.1 x hx

theorem CubeValid.sum_pos {T : Finset ℕ} {W : Multiset ℕ} (hW : CubeValid T W) : 1 ≤ W.sum := by
  induction W using Multiset.induction_on with
  | empty => exact absurd rfl hW.2.1
  | cons x W' _ih =>
    have h1 := hW.pos (Multiset.mem_cons_self x W')
    simp only [Multiset.sum_cons]
    omega

theorem CubeValid.tmax_mem {T : Finset ℕ} {W : Multiset ℕ} (hW : CubeValid T W) :
    tmax T ∈ T := by
  have h := hW.2.2.2 0 (Multiset.zero_mem_powerset W)
  simpa using h

/-- Every shifted size set is a *proper* subset of `T`. -/
theorem TS_card_lt_card {T : Finset ℕ} {W S : Multiset ℕ} (hW : CubeValid T W)
    (_hS : S ∈ W.powerset) : (TS T W S).card < T.card := by
  have hsub := TS_subset T W S
  have hne : TS T W S ≠ T := by
    intro heq
    have hm : tmax T ∈ TS T W S := by
      rw [heq]
      exact hW.tmax_mem
    have hle := (mem_TS_iff.mp hm).2.1
    have := hW.sum_pos
    omega
  exact Finset.card_lt_card ⟨hsub, fun hback => hne (Finset.Subset.antisymm hsub hback)⟩

theorem singleton_powerset (x : ℕ) : (Multiset.cons x 0).powerset = {0} + {Multiset.cons x 0} := by
  rw [Multiset.powerset_cons, Multiset.powerset_zero]
  simp

theorem cubeValid_nonempty {T : Finset ℕ} (hT : 2 ≤ T.card) : (cubeValid T).Nonempty := by
  have hne : T.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨b, hb, hble⟩ := exists_lt_tmax hT
  refine ⟨Multiset.cons (tmax T - b) 0, mem_cubeValid_iff.mpr ⟨?_, ?_, ?_, ?_⟩⟩
  · refine mem_cands (fun x hx => ?_) (tmax T) ?_
    · rcases Multiset.mem_cons.mp hx with h | h
      · omega
      · exact absurd h (Multiset.notMem_zero x)
    · simp only [Multiset.sum_cons, Multiset.sum_zero]
      omega
  · simp
  · simp only [Multiset.sum_cons, Multiset.sum_zero]
    omega
  · intro S hS
    rw [singleton_powerset] at hS
    rcases Multiset.mem_add.mp hS with h | h
    · obtain rfl := Multiset.mem_singleton.mp h
      simpa using tmax_mem hne
    · obtain rfl := Multiset.mem_singleton.mp h
      simp only [Multiset.sum_cons, Multiset.sum_zero, add_zero, Nat.sub_sub_self hble.le]
      exact hb

/-! ### The fuelled recursion -/

/-- The one-sided bound functional. -/
def UBdir (ub : Finset ℕ → ℕ) (T : Finset ℕ) : ℕ :=
  (cubeValid T).fold max 0 fun W =>
    1 + ((W.powerset.filter fun S => S ≠ W).map fun S => ub (TS T W S)).sum

/-- `UB` with fuel `n`: at most `n` peeling levels. -/
def UBfuel : ℕ → Finset ℕ → ℕ
  | 0, T => T.card
  | n + 1, T =>
    if T.card ≤ 1 then T.card
    else min (UBdir (UBfuel n) T) (UBdir (UBfuel n) (reflect T))

/-- The complete maximal-antichain upper bound. -/
def UB (T : Finset ℕ) : ℕ := UBfuel (T.card + 1) T

theorem UBfuel_eq_of_le_one {n : ℕ} {T : Finset ℕ} (h : T.card ≤ 1) : UBfuel n T = T.card := by
  cases n with
  | zero => rfl
  | succ n => simp only [UBfuel, h, ↓reduceIte]

theorem UB_empty : UB (∅ : Finset ℕ) = 0 := UBfuel_eq_of_le_one (by simp)

theorem map_sum_congr {ι : Type*} {M : Type*} [AddCommMonoid M] {f g : ι → M} :
    ∀ (l : Multiset ι), (∀ x ∈ l, f x = g x) → (l.map f).sum = (l.map g).sum := by
  intro l
  induction l using Multiset.induction_on with
  | empty => intro _; rfl
  | cons a l ih =>
    intro h
    rw [Multiset.map_cons, Multiset.map_cons, Multiset.sum_cons, Multiset.sum_cons,
      h a (Multiset.mem_cons_self a l), ih (fun x hx => h x (Multiset.mem_cons_of_mem hx))]

theorem UBdir_congr {f g : Finset ℕ → ℕ} {T : Finset ℕ} {k : ℕ}
    (h : ∀ T' : Finset ℕ, T'.card < k → f T' = g T')
    (hk : ∀ W ∈ cubeValid T, ∀ S ∈ W.powerset, (TS T W S).card < k) :
    UBdir f T = UBdir g T := by
  classical
  unfold UBdir
  rw [Finset.fold_congr (fun W hW => ?_)]
  congr 1
  refine map_sum_congr _ (fun S hS => h _ (hk W hW S (Multiset.mem_filter.mp hS).1))

theorem UBfuel_invariant : ∀ (m n : ℕ) (T : Finset ℕ), T.card ≤ m → m ≤ n →
    UBfuel m T = UBfuel n T := by
  intro m
  induction m with
  | zero =>
    intro n T hc _
    have hT : T = ∅ := Finset.card_eq_zero.mp (Nat.le_zero.mp hc)
    subst hT
    induction n with
    | zero => rfl
    | succ n => simp only [UBfuel, Finset.card_empty, Nat.zero_le, ↓reduceIte]
  | succ m ih =>
    intro n T hc hn
    have key : ∀ (j : ℕ) (T' : Finset ℕ), 1 ≤ j → T'.card ≤ m + 1 →
        UBfuel (m + 1) T' = UBfuel (m + 1 + j) T' := by
      intro j T' hj hc'
      obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
      have hfuel : m + 1 + (j + 1) = m + 1 + j + 1 := by omega
      rw [hfuel]
      simp only [UBfuel]
      by_cases h1 : T'.card ≤ 1
      · simp only [h1, ↓reduceIte]
      · simp only [h1, ↓reduceIte]
        have hk1 : ∀ W ∈ cubeValid T', ∀ S ∈ W.powerset, (TS T' W S).card < T'.card := by
          intro W hW S hS
          exact TS_card_lt_card (mem_cubeValid_iff.mp hW) hS
        have hk2 : ∀ W ∈ cubeValid (reflect T'), ∀ S ∈ W.powerset,
            (TS (reflect T') W S).card < T'.card := by
          intro W hW S hS
          exact Nat.lt_of_lt_of_le (TS_card_lt_card (mem_cubeValid_iff.mp hW) hS)
            (Nat.le_of_eq (card_reflect T'))
        have hcongr : ∀ X : Finset ℕ, X.card < T'.card → UBfuel m X = UBfuel (m + 1 + j) X :=
          fun X hX => ih (m + 1 + j) X (by omega) (by omega)
        rw [UBdir_congr hcongr hk1, UBdir_congr hcongr hk2]
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    rcases Nat.eq_zero_or_pos k with h | h
    · subst h
      simp only [Nat.add_zero]
    · exact key k T h hc

theorem UB_rec {T : Finset ℕ} (hT : 2 ≤ T.card) :
    UB T = min (UBdir UB T) (UBdir UB (reflect T)) := by
  rw [show UB T = UBfuel (T.card + 1) T from rfl]
  have h1 : ¬ T.card ≤ 1 := by omega
  simp only [UBfuel, h1, ↓reduceIte]
  have hk1 : ∀ W ∈ cubeValid T, ∀ S ∈ W.powerset, (TS T W S).card < T.card := fun W hW S hS =>
    TS_card_lt_card (mem_cubeValid_iff.mp hW) hS
  have hk2 : ∀ W ∈ cubeValid (reflect T), ∀ S ∈ W.powerset,
      (TS (reflect T) W S).card < T.card := by
    intro W hW S hS
    exact Nat.lt_of_lt_of_le (TS_card_lt_card (mem_cubeValid_iff.mp hW) hS)
      (Nat.le_of_eq (card_reflect T))
  have hcongr : ∀ T' : Finset ℕ, T'.card < T.card → UBfuel T.card T' = UB T' :=
    fun T' hT' =>
      (UBfuel_invariant (T'.card + 1) T.card T' (by omega) (by omega)).symm
  exact congrArg₂ min (UBdir_congr hcongr hk1) (UBdir_congr hcongr hk2)

theorem le_UBdir_of_mem {T : Finset ℕ} {W : Multiset ℕ} (hW : W ∈ cubeValid T)
    (ub : Finset ℕ → ℕ) :
    1 + ((W.powerset.filter fun S => S ≠ W).map fun S => ub (TS T W S)).sum ≤ UBdir ub T :=
  (Finset.le_fold_max _).2 (Or.inr ⟨W, hW, le_rfl⟩)

theorem UBdir_le {T : Finset ℕ} {ub : Finset ℕ → ℕ} {c : ℕ}
    (h : ∀ W ∈ cubeValid T,
      1 + ((W.powerset.filter fun S => S ≠ W).map fun S => ub (TS T W S)).sum ≤ c) :
    UBdir ub T ≤ c :=
  (Finset.fold_max_le _).2 ⟨Nat.zero_le c, h⟩

theorem UB_le {T : Finset ℕ} {c : ℕ} (hT : 2 ≤ T.card)
    (h : ∀ W ∈ cubeValid T,
      1 + ((W.powerset.filter fun S => S ≠ W).map fun S => UB (TS T W S)).sum ≤ c)
    (h' : ∀ W ∈ cubeValid (reflect T),
      1 + ((W.powerset.filter fun S => S ≠ W).map fun S => UB (TS (reflect T) W S)).sum ≤ c) :
    UB T ≤ c := by
  rw [UB_rec hT]
  have _h2 := UBdir_le h'
  exact min_le_iff.mpr (Or.inl (UBdir_le h))

theorem UB_pos {T : Finset ℕ} (hT : T.Nonempty) : 1 ≤ UB T := by
  rcases Nat.lt_or_ge T.card 2 with h2 | h2
  · have h1 : T.card = 1 := by
      have h0 := Finset.card_pos.mpr hT
      omega
    have h3 : UB T = T.card := UBfuel_eq_of_le_one h1.le
    rw [h3, h1]
  · rw [UB_rec h2]
    obtain ⟨W, hW⟩ := cubeValid_nonempty h2
    have h1 : 1 ≤ UBdir UB T := le_trans (Nat.le_add_right 1 _) (le_UBdir_of_mem hW UB)
    obtain ⟨W', hW'⟩ := cubeValid_nonempty (T := reflect T) (by rw [card_reflect]; exact h2)
    have h1' : 1 ≤ UBdir UB (reflect T) := le_trans (Nat.le_add_right 1 _) (le_UBdir_of_mem hW' UB)
    exact le_min h1 h1'

end Erdos1183
