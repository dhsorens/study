# (De)Serialization Toy Examples

This directory illustrates RLP (de)serialization between **Rust** and **Lean 4**.

The shared payload is a simple RLP list: `[42, "hello"]`.

## Layout

```text
serialization/
├── data.rlp          # wire format (written by either program)
├── rust/             # serialize + deserialize using the `rlp` crate
└── lean/             # serialize + deserialize with a minimal hand-written encoder
```

## Run it

From the repo root, run these in order to exercise both directions:

```bash
# Rust → Lean
cd rust && cargo run -- encode
cd ../lean && lake exe serialization-lean decode

# Lean → Rust
cd ../lean && lake exe serialization-lean encode
cd ../rust && cargo run -- decode
```

Each `encode` writes `data.rlp` at the repo root. Each `decode` reads that file and checks the value is `[42, "hello"]`.

Both encoders should produce the same 8 bytes:

```text
c7 2a 85 68 65 6c 6c 6f
```

- `c7` — RLP list, 7 bytes of payload
- `2a` — integer 42 (single byte < 0x80)
- `85` — string prefix (0x80 + length 5)
- `68656c6c6f` — `"hello"`

## Notes

- **Rust** uses the [`rlp`](https://crates.io/crates/rlp) crate for a general encoder/decoder.
- **Lean** implements a small RLP **encoder** plus a payload-specific **decoder** that checks the byte layout for this example. A fully generic Lean decoder is a good next step when you want to go deeper.
