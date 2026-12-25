module

public import Mathlib

public import Erdos1183.Recipe

/-!
# The prefix-tree certificate and its soundness

A **certificate tree** says that every binary word (every rank colouring) has a prefix whose two
colour classes carry certified families of a large total size:

* `Cert.leaf r0 r1`: the two recipes, for the two colours of the prefix reached;
* `Cert.node c0 c1`: branch on the next letter (next letter `false`: `c0`, `true`: `c1`).

`ok n z0 z1 c` walks the whole tree: a leaf passes when the prefix has word length at least `2`
and `500 * (sizeN r0 z0 + sizeN r1 z1) ≥ 611 * n`, i.e. when the certified paired size is at
least `ρ = 611/500` per letter; along the way the masks are recorded by adding `2 ^ n` per
letter, which `maskOf_add_two_pow` identifies with the rank mask of the word.  The tree is compiled into the Lean terms of
`Erdos1183/Certificate.lean` (assembled from the chunk modules `Erdos1183/CertChunks/*`, each
checked by its own kernel-evaluated theorem) and `cert_exists` states that it passes the test.

`ok_sound` turns a passing tree into the statement that every word has a good prefix; the
colour-exchange mirror `mirror` lets the generated tree (which starts with the letter `false`)
cover both first letters.  The definitions live in `Erdos1183/CertCore`.
-/

@[expose] public section

open scoped Classical

namespace Erdos1183

/-! ### Rank masks of a word -/

/-- The rank mask of the first `n` letters of the word `w` that equal `b`. -/
def maskOf (w : ℕ → Bool) : ℕ → Bool → ℕ
  | 0, _ => 0
  | n + 1, b => (if w n = b then 2 ^ n else 0) ||| maskOf w n b

theorem testBit_maskOf (w : ℕ → Bool) (b : Bool) :
    ∀ (n i : ℕ), (maskOf w n b).testBit i = decide (i < n ∧ w i = b) := by
  intro n
  induction n with
  | zero =>
    intro i
    simp [maskOf]
  | succ n ih =>
    intro i
    by_cases h : w n = b
    · rw [maskOf, ite_eq_left h, Nat.testBit_or, Nat.testBit_two_pow, ih]
      by_cases h2 : n = i
      · subst h2
        simp [h]
      · have hlt : (i < n ∧ w i = b) ↔ (i < n + 1 ∧ w i = b) := by
          constructor
          · rintro ⟨h3, h4⟩
            exact ⟨by omega, h4⟩
          · rintro ⟨h3, h4⟩
            exact ⟨by omega, h4⟩
        simp [h2, hlt]
    · rw [maskOf, ite_eq_right h, Nat.zero_or, ih]
      have hlt : (i < n ∧ w i = b) ↔ (i < n + 1 ∧ w i = b) := by
        constructor
        · rintro ⟨h3, h4⟩
          exact ⟨by omega, h4⟩
        · rintro ⟨h3, h4⟩
          rcases Nat.lt_or_ge i n with h5 | h5
          · exact ⟨h5, h4⟩
          · have : i = n := by omega
            subst this
            exact absurd h4 h
      simp [hlt]

theorem maskOf_not (w : ℕ → Bool) : ∀ (n : ℕ) (b : Bool),
    maskOf (fun i => !w i) n b = maskOf w n (!b) := by
  intro n
  induction n with
  | zero =>
    intro b
    rfl
  | succ n ih =>
    intro b
    rw [maskOf, maskOf, ih]
    congr 1
    cases hw : w n <;> cases b <;> simp [*]

/-- **The ranks in the mask of the first `n ≤ 64` letters are exactly the positions `i < n` with
`w i = b`.** -/
theorem mem_bits_maskOf {w : ℕ → Bool} {b : Bool} {n i : ℕ} (hn : n ≤ 64) :
    i ∈ bits (maskOf w n b) ↔ (i < n ∧ w i = b) := by
  rw [mem_bits, testBit_maskOf, decide_eq_true_eq]
  constructor
  · rintro ⟨-, h⟩
    exact h
  · rintro ⟨h1, h2⟩
    exact ⟨by omega, h1, h2⟩

/-- **The mask of a prefix is below `2 ^ n`.** -/
theorem maskOf_lt (w : ℕ → Bool) (b : Bool) : ∀ n : ℕ, maskOf w n b < 2 ^ n := by
  intro n
  induction n with
  | zero => simp [maskOf]
  | succ n ih =>
    rw [maskOf]
    have hpow : 2 ^ n < 2 ^ (n + 1) := Nat.pow_lt_pow_right (by norm_num) (Nat.lt_succ_self n)
    by_cases h : w n = b
    · rw [ite_eq_left h]
      exact Nat.or_lt_two_pow hpow (lt_of_lt_of_le ih (Nat.le_of_lt hpow))
    · rw [ite_eq_right h, Nat.zero_or]
      exact lt_trans ih hpow

/-- **A rank below `n` can be added to the mask of the first `n` letters with `+` or with `|||`.** -/
theorem maskOf_add_two_pow (w : ℕ → Bool) (b : Bool) (n : ℕ) :
    maskOf w n b + 2 ^ n = 2 ^ n ||| maskOf w n b := by
  rw [Nat.or_comm, Nat.or_two_pow_eq_add_of_lt (maskOf_lt w b n)]

/-! ### Soundness -/

/-- **Soundness of a passing tree.**  If `ok n z0 z1 c` passes and `z0`, `z1` are the rank masks
of the first `n` letters of the word `w`, then some prefix of `w` of word length `ℓ` between `n`
and `n + depth c` (and at least `2`) carries two recipes whose certified paired size is at least
`611 / 500` per letter. -/
theorem ok_sound : ∀ (c : Cert) (n z0 z1 : ℕ) (w : ℕ → Bool),
    z0 = maskOf w n false → z1 = maskOf w n true → ok n z0 z1 c = true →
    ∃ ℓ r0 r1, n ≤ ℓ ∧ ℓ ≤ n + depth c ∧ 2 ≤ ℓ ∧
      500 * (sizeN r0 (maskOf w ℓ false) + sizeN r1 (maskOf w ℓ true)) ≥ 611 * ℓ := by
  intro c
  induction c with
  | leaf a b =>
    intro n z0 z1 w h0 h1 hok
    subst h0
    subst h1
    rw [ok] at hok
    rw [Bool.and_eq_true, decide_eq_true_eq, decide_eq_true_eq] at hok
    exact ⟨n, a, b, Nat.le_refl n, Nat.le_refl n, hok.1, hok.2⟩
  | node c0 c1 ih0 ih1 =>
    intro n z0 z1 w h0 h1 hok
    subst h0
    subst h1
    rw [ok, Bool.and_eq_true] at hok
    obtain ⟨hk0, hk1⟩ := hok
    have hm0 : maskOf w (n + 1) false = (if w n = false then 2 ^ n else 0) ||| maskOf w n false := rfl
    have hm1 : maskOf w (n + 1) true = (if w n = true then 2 ^ n else 0) ||| maskOf w n true := rfl
    cases hw : w n with
    | false =>
      rw [hw, ite_eq_left rfl] at hm0
      rw [hw, ite_eq_right (by simp)] at hm1
      obtain ⟨ℓ, r0, r1, hle1, hle2, hge, hval⟩ :=
        ih0 (n + 1) (maskOf w n false + 2 ^ n) (maskOf w n true) w
          (by rw [hm0, maskOf_add_two_pow]) (by rw [hm1]; exact (Nat.zero_or _).symm) hk0
      exact ⟨ℓ, r0, r1, by omega,
        Nat.le_trans hle2 (by rw [depth_node]; omega), hge, hval⟩
    | true =>
      rw [hw, ite_eq_right (by simp)] at hm0
      rw [hw, ite_eq_left rfl] at hm1
      obtain ⟨ℓ, r0, r1, hle1, hle2, hge, hval⟩ :=
        ih1 (n + 1) (maskOf w n false) (maskOf w n true + 2 ^ n) w
          (by rw [hm0]; exact (Nat.zero_or _).symm) (by rw [hm1, maskOf_add_two_pow]) hk1
      exact ⟨ℓ, r0, r1, by omega,
        Nat.le_trans hle2 (by rw [depth_node]; omega), hge, hval⟩

/-- **Every word has a good prefix.**  From a certificate tree whose root branches on the first
letter (the generated tree `c` for words starting with `false`, and its colour mirror for words
starting with `true`). -/
theorem cert_sound (c : Cert) (w : ℕ → Bool)
    (h : ok 0 0 0 (Cert.node c (mirror c)) = true) :
    ∃ ℓ r0 r1, 2 ≤ ℓ ∧ ℓ ≤ 1 + depth c ∧
      500 * (sizeN r0 (maskOf w ℓ false) + sizeN r1 (maskOf w ℓ true)) ≥ 611 * ℓ := by
  rw [ok, Bool.and_eq_true] at h
  obtain ⟨hk0, hk1⟩ := h
  cases hw : w 0 with
  | false =>
    obtain ⟨ℓ, r0, r1, hle1, hle2, hge, hval⟩ :=
      ok_sound c 1 (0 ||| 2 ^ 0) 0 w (by simp [maskOf, hw]) (by simp [maskOf, hw]) hk0
    exact ⟨ℓ, r0, r1, hge, by omega, hval⟩
  | true =>
    rw [mirror_ok] at hk1
    obtain ⟨ℓ, r0, r1, hle1, hle2, hge, hval⟩ :=
      ok_sound c 1 (0 ||| 2 ^ 0) 0 (fun i => !w i) (by simp [maskOf, hw]) (by simp [maskOf, hw]) hk1
    rw [maskOf_not, maskOf_not, Bool.not_false, Bool.not_true, Nat.add_comm] at hval
    exact ⟨ℓ, r1, r0, hge, by omega, hval⟩

end Erdos1183
