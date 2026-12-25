module

public import Std

/-!
# The certificate core: recipes, size shadow, prefix trees and the kernel-checked test

This module imports only `Std` so that the generated chunk modules of the certificate
(`Erdos1183/CertChunks/*`) elaborate without loading Mathlib.  Everything the kernel-checked
certificate test needs is here:

* `Recipe`: the three constructions (`chain`, `join j l r`, `double d b`) of Ali Uyar's rank-word
  framework for Erdős #1183, credited in `README.md` and `NOTICE`;
* `popc`, `sizeN`: the Nat-valued shadow of the certified size of a recipe on a rank mask;
* `Cert`: a prefix tree (`leaf r0 r1`, `node c0 c1`);
* `ok`: the test of a whole tree (a leaf passes when the prefix has word length at least `2` and
  `500 * (sizeN r0 z0 + sizeN r1 z1) ≥ 611 * n`, i.e. the certified paired size is at least
  `611 / 500` per letter; the masks are recorded by adding `2 ^ n` per letter);
* `mirror`, `mirror_ok`: colour exchange.

The link between `sizeN` and explicit union/intersection-closed families is `recipe_spec` in
`Erdos1183/Recipe.lean`; the soundness of a passing tree is `cert_sound` in `Erdos1183/Cert.lean`.
-/

@[expose] public section

namespace Erdos1183

/-! ### Recipes -/

/-- The three constructions. -/
inductive Recipe where
  | chain : Recipe
  | join (j : Nat) (left right : Recipe) : Recipe
  | double (d : Nat) (base : Recipe) : Recipe

/-- The lower `j + 1` bits, that is `2 ^ (j + 1) - 1`.  The power is written `Nat.pow` and not `^` on
purpose: this module imports only `Std`, while `Challenge.lean` restates the definition with
`Mathlib` imported, where `^` on `Nat` goes through Mathlib's `Monoid` instance; `lake comparator`
requires the restated definitions to be the same terms, and `Nat.pow` is the same constant in both
environments. -/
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

/-- The Nat-valued size shadow used by the kernel-checked certificate test. -/
def sizeN : Recipe → Nat → Nat
  | .chain, z => popc z
  | .join j l r, z => sizeN l (z &&& lowMask j) + (sizeN r (z >>> j) - 1)
  | .double d b, z => if d = 0 then sizeN b (z &&& (z >>> d)) else 2 * sizeN b (z &&& (z >>> d))

/-! ### Prefix trees -/

/-- A prefix-tree certificate for the rank words. -/
inductive Cert where
  | leaf (r0 r1 : Recipe) : Cert
  | node (c0 c1 : Cert) : Cert

/-- Tree height (longest root-to-leaf path length in edges); for a half-tree `c` placed below the
root in `Cert.node c (mirror c)`, the longest word length at a leaf is `depth c + 1`. -/
def depth : Cert → Nat
  | .leaf _ _ => 0
  | .node a b => 1 + max (depth a) (depth b)

theorem depth_le_left (a b : Cert) : depth a ≤ depth (Cert.node a b) := by
  rw [depth]
  omega

theorem depth_le_right (a b : Cert) : depth b ≤ depth (Cert.node a b) := by
  rw [depth]
  omega

theorem depth_node (a b : Cert) : depth (Cert.node a b) = 1 + max (depth a) (depth b) := rfl

/-- Colour exchange: swap the two letters at every node and the two recipes at every leaf. -/
def mirror : Cert → Cert
  | .leaf a b => .leaf b a
  | .node x y => .node (mirror y) (mirror x)

theorem mirror_mirror (c : Cert) : mirror (mirror c) = c := by
  induction c with
  | leaf a b => rfl
  | node x y ihx ihy => rw [mirror, mirror, ihx, ihy]

/-- The kernel-checked test of the whole tree.  A node of word length `n` branches on the letter of
rank `n`: the masks are the rank sets of the prefix reached (bit `i` is set iff rank `i` has the
colour), and the new rank `n` is recorded by adding `2 ^ n` (written `Nat.pow 2 n`, see `lowMask`),
which is the same as `z ||| 2 ^ n` because no rank `≥ n` has been recorded yet. -/
def ok : Nat → Nat → Nat → Cert → Bool
  | n, z0, z1, .leaf r0 r1 => decide (2 ≤ n) && decide (500 * (sizeN r0 z0 + sizeN r1 z1) ≥ 611 * n)
  | n, z0, z1, .node c0 c1 =>
      ok (n + 1) (z0 + Nat.pow 2 n) z1 c0 && ok (n + 1) z0 (z1 + Nat.pow 2 n) c1

theorem ok_node (n z0 z1 : Nat) (c0 c1 : Cert) :
    ok n z0 z1 (Cert.node c0 c1) =
      (ok (n + 1) (z0 + Nat.pow 2 n) z1 c0 && ok (n + 1) z0 (z1 + Nat.pow 2 n) c1) := rfl

theorem ok_leaf (n z0 z1 : Nat) (r0 r1 : Recipe) :
    ok n z0 z1 (Cert.leaf r0 r1) =
      (decide (2 ≤ n) && decide (500 * (sizeN r0 z0 + sizeN r1 z1) ≥ 611 * n)) := rfl

theorem mirror_ok : ∀ (c : Cert) (n z0 z1 : Nat), ok n z0 z1 (mirror c) = ok n z1 z0 c := by
  intro c
  induction c with
  | leaf a b =>
    intro n z0 z1
    rw [mirror, ok, ok, Nat.add_comm (sizeN a z1)]
  | node x y ihx ihy =>
    intro n z0 z1
    rw [mirror, ok, ok, ihy, ihx, Bool.and_comm]

/-- Both halves of a passing root must pass. -/
theorem ok_node_left {n z0 z1 : Nat} {c0 c1 : Cert} (h : ok n z0 z1 (Cert.node c0 c1) = true) :
    ok (n + 1) (z0 + Nat.pow 2 n) z1 c0 = true := by
  rw [ok_node, Bool.and_eq_true] at h
  exact h.1

/-- Both halves of a passing root must pass. -/
theorem ok_node_right {n z0 z1 : Nat} {c0 c1 : Cert} (h : ok n z0 z1 (Cert.node c0 c1) = true) :
    ok (n + 1) z0 (z1 + Nat.pow 2 n) c1 = true := by
  rw [ok_node, Bool.and_eq_true] at h
  exact h.2

end Erdos1183
