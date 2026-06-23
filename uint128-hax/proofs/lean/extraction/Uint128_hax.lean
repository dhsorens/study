
-- Experimental lean backend for Hax
-- The Hax prelude library can be found in hax/proof-libs/lean
import Hax
import Std.Tactic.Do
import Std.Do.Triple
import Std.Tactic.Do.Syntax
open Std.Do
open Std.Tactic

set_option mvcgen.warning false
set_option linter.unusedVariables false


namespace uint128_hax

--  Wrapping addition on two `u128` values (wraps around modulo 2^128 on overflow).
@[spec]
def wrapping_add_u128 (a : u128) (b : u128) : RustM u128 := do
  (core_models.num.Impl_10.wrapping_add a b)

--  Double a `u128` value using wrapping addition.
@[spec]
def double (x : u128) : RustM u128 := do (wrapping_add_u128 x x)

end uint128_hax

