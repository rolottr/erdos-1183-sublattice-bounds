module

public import Mathlib

public import Erdos1183.LowerBound

public import Erdos1183.Certificate

/-!
# The uniform lower bound for `f`, instantiated with the generated certificate

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree certificate.

The certificate of `Erdos1183/Certificate.lean` has depth `62`, so with
`N = need 62 62`:

* `f_lower_bound_thm` : `611 * n ≤ 1000 * f n + 611 * N`, i.e. `f n ≥ 611n/1000 − 611N/1000`;
* `f_lower_bound_real_thm` : the same over `ℝ`;
* `f_lower_bound_beats_53_88_thm` : `f n ≥ 53n/88 − 611N/1000`, the form of the published
  `53n/88 − O(1)` bound (the coefficient `53/88` is smaller than `611/1000`).
-/

@[expose] public section

open scoped Classical

namespace Erdos1183.Upstream

/-- **The uniform lower bound for `f`** (`Erdos1183.Upstream.f_lower_thm'` with the generated
certificate): `611 * n ≤ 1000 * f n + 611 * need 62 62`. -/
theorem f_lower_bound_thm (n : ℕ) : 611 * n ≤ 1000 * f n + 611 * need 62 62 :=
  f_lower_thm' Erdos1183.certSkel Erdos1183.cert_ok
    ((Nat.le_of_eq Erdos1183.cert_depth_eq).trans (by decide))
    n 62 Erdos1183.cert_depth_eq

/-- **The uniform lower bound for `f` over `ℝ`.** -/
theorem f_lower_bound_real_thm (n : ℕ) :
    (611 / 1000 : ℝ) * n - (611 / 1000) * ((need 62 62 : ℕ) : ℝ) ≤ (f n : ℝ) :=
  lower_bound_real n 62 (f_lower_bound_thm n)

/-- **The bound in the form `53n / 88 - O(1)`.** -/
theorem f_lower_bound_beats_53_88_thm (n : ℕ) :
    (53 / 88 : ℝ) * n - (611 / 1000 : ℝ) * ((need 62 62 : ℕ) : ℝ) ≤ (f n : ℝ) :=
  lower_bound_implies_53_88 n 62 (f_lower_bound_real_thm n)

end Erdos1183.Upstream
