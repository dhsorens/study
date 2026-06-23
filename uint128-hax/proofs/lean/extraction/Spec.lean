-- Toy spec/proof about the hax-extracted `u128` code in `Uint128_hax.lean`.
import Uint128_hax
import Hax
import Std.Tactic.Do
import Std.Do.Triple
import Std.Tactic.Do.Syntax
open Std.Do
open Std.Tactic

set_option mvcgen.warning false
set_option linter.unusedVariables false

namespace uint128_hax

/-- `double x` returns exactly `x + x` (wrapping `u128` addition). -/
theorem double_spec (x : u128) :
    ⦃ ⌜ True ⌝ ⦄
    (double x)
    ⦃ ⇓ r => ⌜ r = x + x ⌝ ⦄ := by
  mvcgen [double, wrapping_add_u128]

/-- The extracted wrapping addition is commutative. -/
theorem wrapping_add_comm (a b : u128) :
    ⦃ ⌜ True ⌝ ⦄
    (do
      let l ← wrapping_add_u128 a b
      let r ← wrapping_add_u128 b a
      pure (l = r))
    ⦃ ⇓ post => ⌜ post ⌝ ⦄ := by
  mvcgen [wrapping_add_u128]
  exact UInt128.add_comm a b

end uint128_hax
