module

public import Erdos1183.Basic
public import Erdos1183.Birkhoff
public import Erdos1183.UB
public import Erdos1183.Bridge
public import Erdos1183.Main
public import Erdos1183.Extremal
public import Erdos1183.Cut
public import Erdos1183.Product
public import Erdos1183.Doubling
public import Erdos1183.Upstream

public import Erdos1183.CertCore
public import Erdos1183.Recipe
public import Erdos1183.Cert
public import Erdos1183.Ramsey
public import Erdos1183.Certificate
public import Erdos1183.Rounds
public import Erdos1183.LowerBound
public import Erdos1183.LowerBoundCert

/-!
# Erdős Problem #1183: union/intersection-closed families, the maximal-antichain upper bound and
the uniform lower bound `f(n) ≥ 611n/1000 − O(1)`

Umbrella module for the `Erdos1183` development.  Every module starts with the `module`
header and imports only Mathlib and earlier `Erdos1183` modules.  There is no `sorry`, `admit`
or `native_decide` anywhere; the standard axioms only.

* `Erdos1183.Basic`: union/intersection-closed families (`UIClosed`), least/greatest members,
  join-irreducibles (`Q`) and the set-level Birkhoff decomposition `A = L ∪ ⋃ {q ∈ Q | q ⊆ A}`.
* `Erdos1183.Birkhoff`: the Birkhoff map `Phi` is a lattice isomorphism on down-sets; private
  sets `D q` and weights `w q`; `|Phi L I| = |L| + ∑_{q ∈ I} |D q|`.
* `Erdos1183.UB`: cube-valid weight multisets, shifted size sets `TS`, the one-sided functional
  `UBdir`, the fuelled recursion `UBfuel` and the bound `UB T = min (UBdir T) (UBdir (reflect T))`.
* `Erdos1183.Bridge`: `Finset.powerset` versus `Multiset.powerset`.
* `Erdos1183.Main`: maximal join-irreducibles, the direct recurrence bound and the main theorem
  `ub_main_thm : F.card ≤ UB T`.
* `Erdos1183.Extremal`: the exact extremal function `H`, `H ≤ UB`, tightness on full cubes and
  arithmetic progressions (`ub_eq_two_pow_thm`, `ub_ap_thm`, `H_ap_thm`).
* `Erdos1183.Cut`: the valid single-weight bound and the refutation of the naive cut lemmas.
* `Erdos1183.Product`: the product of union/intersection-closed families and Lemma PF.
* `Erdos1183.Doubling`: the `×2` doubling construction `9 * 2 ^ (L - 1) ≤ H (td3 L)`.
* `Erdos1183.Upstream`: the pinned upstream definitions (`IsMonochromatic`, `f`, `F`) and the
  bridge `f n ≤ max (H (sizeSet c false)) (H (sizeSet c true))`.
* `Erdos1183.CertCore`: recipes (`chain`, `join`, `double`: the three constructions of Ali Uyar's
  rank-word framework, credited in `README.md` and `NOTICE`), the size shadow `sizeN`, the prefix
  trees `Cert` and the kernel-checked test `ok`; imports `Std` only, so the chunk modules of the
  certificate elaborate without Mathlib.
* `Erdos1183.Recipe`: the explicit families `build` of the recipes and `recipe_spec` (closed,
  member sizes are ranks, at least `sizeN` members).
* `Erdos1183.Cert`: rank masks of words and the soundness `cert_sound` of a passing tree.
* `Erdos1183.Ramsey`: finite Ramsey numbers and rank-homogeneous sets (`select_rank_homogeneous`).
* `Erdos1183.CertChunks/C0001 … C0574`: the generated certificate tree at the paired ratio
  `611 / 500`, one subtree per module, each with its own kernel-evaluated test.
* `Erdos1183.Certificate`: the skeleton and `cert_exists_thm`.
* `Erdos1183.Rounds`: the transfer from a passing tree to a run of rounds
  (`rounds_exist`, `exists_big_family`).
* `Erdos1183.LowerBound`, `Erdos1183.LowerBoundCert`: the uniform lower bound for the upstream
  `f` and its instantiation with the generated certificate.
-/
