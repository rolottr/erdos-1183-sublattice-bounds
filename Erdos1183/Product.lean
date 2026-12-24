module

public import Mathlib

public import Erdos1183.Extremal

/-!
# The product-layer multi-scale lower bound (Lemma PF)

The **product** of two union/intersection-closed families `F` (over `α`) and `G` (over `γ`) is
the family `A ⊔ B`, `A ∈ F`, `B ∈ G`, of subsets of `α ⊕ γ`.  It is union/intersection-closed,
has `|F| · |G|` members, and member sizes add.

**Lemma PF.**  Fix a size set `T`, a base size `s`, a stride `q > 0` and a cell count `c₀`.
Let `TAIL` be any union/intersection-closed family whose member sizes `t` all satisfy
`s + t + q a ∈ T` for every `a ≤ c₀`.  Then the product of the cell-powerset family (base `s`,
`c₀` cells of size `q`) with `TAIL` is union/intersection-closed, has `2 ^ c₀ * |TAIL|` members,
and all member sizes lie in `T`; consequently `2 ^ c₀ * |TAIL| ≤ H T`.  The grid layers of the
layered chain+grid construction are the special case where `TAIL` is a chain of prefix cuts
(`UIClosed_of_chain`).
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

theorem map_inter_emb {α β : Type*} [DecidableEq α] [DecidableEq β] (f : α ↪ β)
    (s t : Finset α) : (s ∩ t).map f = s.map f ∩ t.map f := by
  ext x
  simp only [Finset.mem_map, Finset.mem_inter]
  constructor
  · rintro ⟨a, ⟨ha, ha'⟩, rfl⟩
    exact ⟨⟨a, ha, rfl⟩, a, ha', rfl⟩
  · rintro ⟨⟨a, ha, rfl⟩, a', hmem, heq⟩
    have he : a' = a := f.injective heq
    exact ⟨a', ⟨he ▸ ha, hmem⟩, heq⟩

/-- The product family `{A ⊔ B | A ∈ F, B ∈ G}` over `α ⊕ γ`. -/
def prod2.{uα, uγ} {α : Type uα} {γ : Type uγ} [DecidableEq α] [DecidableEq γ]
    (F : Finset (Finset α)) (G : Finset (Finset γ)) : Finset (Finset (α ⊕ γ)) :=
  (F ×ˢ G).image fun p =>
    p.1.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪ p.2.map (Function.Embedding.inr : γ ↪ α ⊕ γ)

theorem mem_prod2_iff {α γ : Type*} [DecidableEq α] [DecidableEq γ] {F : Finset (Finset α)}
    {G : Finset (Finset γ)} {X : Finset (α ⊕ γ)} :
    X ∈ prod2 F G ↔ ∃ A ∈ F, ∃ B ∈ G,
      X = A.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪
        B.map (Function.Embedding.inr : γ ↪ α ⊕ γ) := by
  constructor
  · intro h
    obtain ⟨⟨A, B⟩, hAB, hX⟩ := Finset.mem_image.mp h
    obtain ⟨hA, hB⟩ := Finset.mem_product.mp hAB
    exact ⟨A, hA, B, hB, hX.symm⟩
  · rintro ⟨A, hA, B, hB, rfl⟩
    exact Finset.mem_image.mpr ⟨(A, B), Finset.mem_product.mpr ⟨hA, hB⟩, rfl⟩

/-- **The product of union/intersection-closed families is union/intersection-closed.** -/
theorem UIClosed_prod2 {α γ : Type*} [DecidableEq α] [DecidableEq γ] {F : Finset (Finset α)}
    {G : Finset (Finset γ)} (hF : UIClosed F) (hG : UIClosed G) : UIClosed (prod2 F G) := by
  intro X hX Y hY
  obtain ⟨A, hA, B, hB, rfl⟩ := mem_prod2_iff.mp hX
  obtain ⟨A', hA', B', hB', rfl⟩ := mem_prod2_iff.mp hY
  constructor
  · refine mem_prod2_iff.mpr ⟨A ∪ A', (hF hA hA').1, B ∪ B', (hG hB hB').1, ?_⟩
    simp only [Finset.map_union, Finset.union_assoc, Finset.union_left_comm]
  · refine mem_prod2_iff.mpr ⟨A ∩ A', (hF hA hA').2, B ∩ B', (hG hB hB').2, ?_⟩
    rw [map_inter_emb, map_inter_emb]
    ext x
    constructor
    · intro hx
      obtain ⟨hx1, hx2⟩ := Finset.mem_inter.mp hx
      rcases Finset.mem_union.mp hx1 with h1 | h1 <;> rcases Finset.mem_union.mp hx2 with h2 | h2
      · exact Finset.mem_union.mpr (Or.inl (Finset.mem_inter.mpr ⟨h1, h2⟩))
      · obtain ⟨a, -, rfl⟩ := Finset.mem_map.mp h1
        obtain ⟨b, -, hb⟩ := Finset.mem_map.mp h2
        exact absurd hb Sum.inr_ne_inl
      · obtain ⟨b, -, rfl⟩ := Finset.mem_map.mp h1
        obtain ⟨a, -, ha⟩ := Finset.mem_map.mp h2
        exact absurd ha Sum.inl_ne_inr
      · exact Finset.mem_union.mpr (Or.inr (Finset.mem_inter.mpr ⟨h1, h2⟩))
    · intro hx
      rcases Finset.mem_union.mp hx with hx | hx
      · obtain ⟨h1, h2⟩ := Finset.mem_inter.mp hx
        exact Finset.mem_inter.mpr ⟨Finset.mem_union.mpr (Or.inl h1),
          Finset.mem_union.mpr (Or.inl h2)⟩
      · obtain ⟨h1, h2⟩ := Finset.mem_inter.mp hx
        exact Finset.mem_inter.mpr ⟨Finset.mem_union.mpr (Or.inr h1),
          Finset.mem_union.mpr (Or.inr h2)⟩

/-- Member sizes add in a product. -/
theorem card_mem_prod2 {α γ : Type*} [DecidableEq α] [DecidableEq γ] {F : Finset (Finset α)}
    {G : Finset (Finset γ)} {X : Finset (α ⊕ γ)} (hX : X ∈ prod2 F G) :
    ∃ A ∈ F, ∃ B ∈ G, X.card = A.card + B.card := by
  obtain ⟨A, hA, B, hB, rfl⟩ := mem_prod2_iff.mp hX
  refine ⟨A, hA, B, hB, ?_⟩
  rw [Finset.card_union_of_disjoint, Finset.card_map, Finset.card_map]
  rw [Finset.disjoint_left]
  intro x hx1 hx2
  obtain ⟨a, -, ha⟩ := Finset.mem_map.mp hx1
  obtain ⟨b, -, hb⟩ := Finset.mem_map.mp hx2
  simp only [Function.Embedding.inl_apply, Function.Embedding.inr_apply] at ha hb
  rw [← hb] at ha
  exact Sum.inl_ne_inr ha

theorem inl_image_eq_of_prod2 {α γ : Type*} [DecidableEq α] [DecidableEq γ] {A A' : Finset α}
    {B B' : Finset γ} (heq : A.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪
      B.map (Function.Embedding.inr : γ ↪ α ⊕ γ) =
      A'.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪
        B'.map (Function.Embedding.inr : γ ↪ α ⊕ γ)) :
    A.map (Function.Embedding.inl : α ↪ α ⊕ γ) = A'.map (Function.Embedding.inl : α ↪ α ⊕ γ) := by
  apply Finset.Subset.antisymm
  · intro z hz
    obtain ⟨a, ha, rfl⟩ := Finset.mem_map.mp hz
    have hz' : Sum.inl a ∈ A'.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪
        B'.map (Function.Embedding.inr : γ ↪ α ⊕ γ) := by
      rw [← heq]
      exact Finset.mem_union_left _ (Finset.mem_map.mpr ⟨a, ha, rfl⟩)
    rcases Finset.mem_union.mp hz' with h | h
    · exact h
    · obtain ⟨b, -, hb⟩ := Finset.mem_map.mp h
      simp only [Function.Embedding.inr_apply] at hb
      exact absurd hb Sum.inr_ne_inl
  · intro z hz
    obtain ⟨a, ha, rfl⟩ := Finset.mem_map.mp hz
    have hz' : Sum.inl a ∈ A.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪
        B.map (Function.Embedding.inr : γ ↪ α ⊕ γ) := by
      rw [heq]
      exact Finset.mem_union_left _ (Finset.mem_map.mpr ⟨a, ha, rfl⟩)
    rcases Finset.mem_union.mp hz' with h | h
    · exact h
    · obtain ⟨b, -, hb⟩ := Finset.mem_map.mp h
      simp only [Function.Embedding.inr_apply] at hb
      exact absurd hb Sum.inr_ne_inl

theorem inr_image_eq_of_prod2 {α γ : Type*} [DecidableEq α] [DecidableEq γ] {A A' : Finset α}
    {B B' : Finset γ} (heq : A.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪
      B.map (Function.Embedding.inr : γ ↪ α ⊕ γ) =
      A'.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪
        B'.map (Function.Embedding.inr : γ ↪ α ⊕ γ)) :
    B.map (Function.Embedding.inr : γ ↪ α ⊕ γ) = B'.map (Function.Embedding.inr : γ ↪ α ⊕ γ) := by
  apply Finset.Subset.antisymm
  · intro z hz
    obtain ⟨b, hb, rfl⟩ := Finset.mem_map.mp hz
    have hz' : Sum.inr b ∈ A'.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪
        B'.map (Function.Embedding.inr : γ ↪ α ⊕ γ) := by
      rw [← heq]
      exact Finset.mem_union_right _ (Finset.mem_map.mpr ⟨b, hb, rfl⟩)
    rcases Finset.mem_union.mp hz' with h | h
    · obtain ⟨a, -, ha⟩ := Finset.mem_map.mp h
      simp only [Function.Embedding.inl_apply] at ha
      exact absurd ha Sum.inl_ne_inr
    · exact h
  · intro z hz
    obtain ⟨b, hb, rfl⟩ := Finset.mem_map.mp hz
    have hz' : Sum.inr b ∈ A.map (Function.Embedding.inl : α ↪ α ⊕ γ) ∪
        B.map (Function.Embedding.inr : γ ↪ α ⊕ γ) := by
      rw [heq]
      exact Finset.mem_union_right _ (Finset.mem_map.mpr ⟨b, hb, rfl⟩)
    rcases Finset.mem_union.mp hz' with h | h
    · obtain ⟨a, -, ha⟩ := Finset.mem_map.mp h
      simp only [Function.Embedding.inl_apply] at ha
      exact absurd ha Sum.inl_ne_inr
    · exact h

/-- **The product has `|F| · |G|` members.** -/
theorem card_prod2 {α γ : Type*} [DecidableEq α] [DecidableEq γ] (F : Finset (Finset α))
    (G : Finset (Finset γ)) : (prod2 F G).card = F.card * G.card := by
  unfold prod2
  rw [Finset.card_image_of_injOn, Finset.card_product]
  intro p _ q _ heq
  have hA : p.1 = q.1 := Finset.map_injective _ (inl_image_eq_of_prod2 heq)
  have hB : p.2 = q.2 := Finset.map_injective _ (inr_image_eq_of_prod2 heq)
  exact Prod.ext hA hB

/-- A chain of sets is union/intersection-closed (the grid-layer special case of Lemma PF). -/
theorem UIClosed_of_chain {α : Type*} [DecidableEq α] {C : Finset (Finset α)}
    (hchain : ∀ A ∈ C, ∀ B ∈ C, A ⊆ B ∨ B ⊆ A) : UIClosed C := by
  intro A hA B hB
  rcases hchain A hA B hB with h | h
  · exact ⟨by rw [Finset.union_eq_right.mpr h]; exact hB,
      by rw [Finset.inter_eq_left.mpr h]; exact hA⟩
  · exact ⟨by rw [Finset.union_eq_left.mpr h]; exact hA,
      by rw [Finset.inter_eq_right.mpr h]; exact hB⟩

/-! ### Lemma PF: the product-layer lower bound -/

/-- **Lemma PF (product layer).**  For a size set `T`, a base size `s`, a stride `q > 0`
and a cell count `c₀`: if `TAIL` is union/intersection-closed and every member size `t` of
`TAIL` satisfies `s + t + q a ∈ T` for all `a ≤ c₀`, then the product of the cell-powerset
family (base `s`, `c₀` cells of size `q`) with `TAIL` is union/intersection-closed with all
member sizes in `T` and has `2 ^ c₀ * |TAIL|` members. -/
theorem lemma_PF_thm.{uβ} {β : Type uβ} [DecidableEq β] {T : Finset ℕ} {s q c0 : ℕ}
    {TAIL : Finset (Finset β)}
    (hTAIL : UIClosed TAIL) (hq : 0 < q)
    (hshift : ∀ τ ∈ TAIL, ∃ t, τ.card = t ∧ ∀ a ≤ c0, s + t + q * a ∈ T) :
    UIClosed (prod2 ((Finset.univ : Finset (Fin c0)).powerset.image
        (fun S => cellBase s c0 q ∪ cells s c0 q S)) TAIL) ∧
      (∀ X ∈ prod2 ((Finset.univ : Finset (Fin c0)).powerset.image
        (fun S => cellBase s c0 q ∪ cells s c0 q S)) TAIL, X.card ∈ T) ∧
      (prod2 ((Finset.univ : Finset (Fin c0)).powerset.image
        (fun S => cellBase s c0 q ∪ cells s c0 q S)) TAIL).card = 2 ^ c0 * TAIL.card := by
  refine ⟨UIClosed_prod2 (UIClosed_cellFamily s c0 q) hTAIL, ?_, ?_⟩
  · intro X hX
    obtain ⟨A, hA, B, hB, hcard⟩ := card_mem_prod2 hX
    obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hA
    obtain ⟨t, ht, hta⟩ := hshift B hB
    have hScard : S.card ≤ c0 := by simpa using Finset.card_le_univ S
    have hmem : s + t + q * S.card ∈ T := hta S.card hScard
    have harith : s + S.card * q + t = s + t + q * S.card := by ring
    rw [hcard, card_member, ht, harith]
    exact hmem
  · rw [card_prod2, card_cellFamily s c0 q hq]

/-- **Product-layer lower bound**: `2 ^ c₀ * |TAIL| ≤ H T` under the hypotheses of Lemma PF. -/
theorem lemma_PF_H_thm.{uβ} {β : Type uβ} [DecidableEq β] {T : Finset ℕ} {s q c0 : ℕ}
    {TAIL : Finset (Finset β)}
    (hTAIL : UIClosed TAIL) (hq : 0 < q)
    (hshift : ∀ τ ∈ TAIL, ∃ t, τ.card = t ∧ ∀ a ≤ c0, s + t + q * a ∈ T) :
    2 ^ c0 * TAIL.card ≤ H T := by
  have h := lemma_PF_thm hTAIL hq hshift
  rw [← h.2.2]
  exact H_ge_general h.1 h.2.1

end Erdos1183
