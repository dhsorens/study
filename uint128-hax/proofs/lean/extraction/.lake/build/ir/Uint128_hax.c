// Lean compiler output
// Module: Uint128_hax
// Imports: public import Init public import Hax public import Std.Tactic.Do public import Std.Do.Triple public import Std.Tactic.Do.Syntax
#include <lean/lean.h>
#if defined(__clang__)
#pragma clang diagnostic ignored "-Wunused-parameter"
#pragma clang diagnostic ignored "-Wunused-label"
#elif defined(__GNUC__) && !defined(__CLANG__)
#pragma GCC diagnostic ignored "-Wunused-parameter"
#pragma GCC diagnostic ignored "-Wunused-label"
#pragma GCC diagnostic ignored "-Wunused-but-set-variable"
#endif
#ifdef __cplusplus
extern "C" {
#endif
lean_object* lp_Hax_rust__primitives_arithmetic_wrapping__add__u128(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_Uint128__hax_uint128__hax_wrapping__add__u128(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_Uint128__hax_uint128__hax_wrapping__add__u128___boxed(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_Uint128__hax_uint128__hax_double(lean_object*);
LEAN_EXPORT lean_object* lp_Uint128__hax_uint128__hax_double___boxed(lean_object*);
LEAN_EXPORT lean_object* lp_Uint128__hax_uint128__hax_wrapping__add__u128(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; 
x_3 = lp_Hax_rust__primitives_arithmetic_wrapping__add__u128(x_1, x_2);
return x_3;
}
}
LEAN_EXPORT lean_object* lp_Uint128__hax_uint128__hax_wrapping__add__u128___boxed(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; 
x_3 = lp_Uint128__hax_uint128__hax_wrapping__add__u128(x_1, x_2);
lean_dec(x_2);
lean_dec(x_1);
return x_3;
}
}
LEAN_EXPORT lean_object* lp_Uint128__hax_uint128__hax_double(lean_object* x_1) {
_start:
{
lean_object* x_2; 
x_2 = lp_Hax_rust__primitives_arithmetic_wrapping__add__u128(x_1, x_1);
return x_2;
}
}
LEAN_EXPORT lean_object* lp_Uint128__hax_uint128__hax_double___boxed(lean_object* x_1) {
_start:
{
lean_object* x_2; 
x_2 = lp_Uint128__hax_uint128__hax_double(x_1);
lean_dec(x_1);
return x_2;
}
}
lean_object* initialize_Init(uint8_t builtin);
lean_object* initialize_Hax_Hax(uint8_t builtin);
lean_object* initialize_Std_Tactic_Do(uint8_t builtin);
lean_object* initialize_Std_Do_Triple(uint8_t builtin);
lean_object* initialize_Std_Tactic_Do_Syntax(uint8_t builtin);
static bool _G_initialized = false;
LEAN_EXPORT lean_object* initialize_Uint128__hax_Uint128__hax(uint8_t builtin) {
lean_object * res;
if (_G_initialized) return lean_io_result_mk_ok(lean_box(0));
_G_initialized = true;
res = initialize_Init(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_Hax_Hax(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_Std_Tactic_Do(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_Std_Do_Triple(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_Std_Tactic_Do_Syntax(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
return lean_io_result_mk_ok(lean_box(0));
}
#ifdef __cplusplus
}
#endif
