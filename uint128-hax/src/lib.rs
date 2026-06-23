/// Wrapping addition on two `u128` values (wraps around modulo 2^128 on overflow).
pub fn wrapping_add_u128(a: u128, b: u128) -> u128 {
    a.wrapping_add(b)
}

/// Double a `u128` value using wrapping addition.
pub fn double(x: u128) -> u128 {
    wrapping_add_u128(x, x)
}
