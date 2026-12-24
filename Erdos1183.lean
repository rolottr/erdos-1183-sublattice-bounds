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

/-!
# Erdős Problem #1183: union/intersection-closed families and the complete maximal-antichain
upper bound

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
  bridge `f n ≤ H (sizeSet c false) + H (sizeSet c true)`.
-/

