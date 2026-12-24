module

public import Mathlib

/-!
# Bridging lemmas between `Finset.powerset` and `Multiset.powerset`

The upper bound `UB` is phrased with weight *multisets* `W` and sums over sub-multisets of
`W` with multiplicity, while a family's decomposition runs over *subsets* of its set of
maximal join-irreducibles.  These lemmas connect the two: the powerset of the image multiset
`s.val.map f` is the image of the `Finset` powerset of `s`.
-/

@[expose] public section

namespace Erdos1183

theorem sum_map_val {ι : Type*} [DecidableEq ι] (s : Finset ι) (f : ι → ℕ) :
    (s.val.map f).sum = ∑ x ∈ s, f x := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.insert_val_of_notMem ha, Multiset.map_cons, Multiset.sum_cons, Finset.sum_insert ha,
      ih]

theorem multiset_powerset_map {ι : Type*} [DecidableEq ι] (f : ι → ℕ) : ∀ s : Multiset ι,
    (s.map f).powerset = s.powerset.map (Multiset.map f) := by
  intro s
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    rw [Multiset.map_cons, Multiset.powerset_cons, ih, Multiset.powerset_cons, Multiset.map_add,
      Multiset.map_map, Multiset.map_map,
      show Function.comp (Multiset.map f) (Multiset.cons a) =
        Function.comp (Multiset.cons (f a)) (Multiset.map f) by
          funext t
          show Multiset.map f (Multiset.cons a t) = Multiset.cons (f a) (Multiset.map f t)
          exact Multiset.map_cons f a t,
      ← Multiset.map_map]

theorem nodup_eq_of_mem_iff {ι : Type*} [DecidableEq ι] {l₁ l₂ : Multiset ι} (h₁ : l₁.Nodup)
    (h₂ : l₂.Nodup) (h : ∀ a, a ∈ l₁ ↔ a ∈ l₂) : l₁ = l₂ := by
  refine Multiset.ext.mpr ?_
  intro a
  by_cases ha : a ∈ l₁
  · rw [Multiset.count_eq_one_of_mem h₁ ha, Multiset.count_eq_one_of_mem h₂ ((h a).mp ha)]
  · have ha2 : a ∉ l₂ := fun hm => ha ((h a).mpr hm)
    rw [Multiset.count_eq_zero.mpr ha, Multiset.count_eq_zero.mpr ha2]

theorem Finset.powerset_val {ι : Type*} [DecidableEq ι] (s : Finset ι) :
    s.powerset.val.map Finset.val = s.val.powerset := by
  refine nodup_eq_of_mem_iff
    (Multiset.Nodup.map (fun a b h => Finset.val_inj.mp h) s.powerset.nodup)
    (Multiset.nodup_powerset.mpr s.nodup) ?_
  intro t
  rw [Multiset.mem_map, Multiset.mem_powerset]
  constructor
  · rintro ⟨u, hu, rfl⟩
    exact (Multiset.le_iff_subset u.nodup).mpr
      (fun a ha => Finset.mem_powerset.mp (Finset.mem_val.mp hu) ha)
  · intro h
    have hsub : t.toFinset ⊆ s := by
      intro a ha
      exact Finset.mem_val.mpr (Multiset.mem_of_le h (Multiset.mem_toFinset.mp ha))
    have htnodup : t.Nodup := Multiset.nodup_of_le h s.nodup
    exact ⟨t.toFinset, Finset.mem_val.mpr (Finset.mem_powerset.mpr hsub),
      (Multiset.toFinset_val _).trans (Multiset.dedup_eq_self.mpr htnodup)⟩

/-- The powerset of an image multiset is the image of the `Finset` powerset. -/
theorem multiset_powerset_val {ι : Type*} [DecidableEq ι] (s : Finset ι) (f : ι → ℕ) :
    (s.val.map f).powerset = s.powerset.val.map (fun t : Finset ι => t.val.map f) := by
  rw [multiset_powerset_map, ← Finset.powerset_val, Multiset.map_map]
  rfl

/-- Every sub-multiset of an image multiset is the image of a subset. -/
theorem exists_subset_of_mem_powerset_map {ι : Type*} [DecidableEq ι] (s : Finset ι) (f : ι → ℕ)
    {S : Multiset ℕ} (hS : S ∈ (s.val.map f).powerset) : ∃ t ⊆ s, S = t.val.map f := by
  rw [multiset_powerset_val] at hS
  obtain ⟨t, ht, htS⟩ := Multiset.mem_map.mp hS
  exact ⟨t, Finset.mem_powerset.mp (Finset.mem_val.mp ht), htS.symm⟩

end Erdos1183
