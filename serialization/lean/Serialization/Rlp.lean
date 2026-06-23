namespace Serialization

namespace Rlp

def expectedNumber : Nat := 42
def expectedText : String := "hello"

def rlpByte (b : UInt8) : ByteArray :=
  ByteArray.mk #[b]

partial def natToBytes (n : Nat) : ByteArray :=
  if n == 0 then
    ByteArray.empty
  else
    natToBytes (n / 256) ++ rlpByte (UInt8.ofNat (n % 256))

partial def bytesToNatGo (data : ByteArray) (i acc : Nat) : Except String Nat :=
  if i == data.size then
    Except.ok acc
  else
    let b := data[i]!
    if acc == 0 && b == 0 then
      Except.error "invalid leading zero in RLP integer"
    else
      bytesToNatGo data (i + 1) (acc * 256 + b.toNat)

def bytesToNat (data : ByteArray) : Except String Nat :=
  if data.isEmpty then
    Except.ok 0
  else
    bytesToNatGo data 0 0

def encodeBytesPayload (data : ByteArray) : ByteArray :=
  let n := data.size
  if n == 1 && data[0]! < 0x80 then
    data
  else if n <= 55 then
    rlpByte (0x80 + n.toUInt8) ++ data
  else
    let lenBytes := natToBytes n
    let lenLen := lenBytes.size
    rlpByte (0xb7 + lenLen.toUInt8) ++ lenBytes ++ data

def encodeNat (n : Nat) : ByteArray :=
  if n == 0 then
    rlpByte 0x80
  else
    encodeBytesPayload (natToBytes n)

def encodeString (s : String) : ByteArray :=
  encodeBytesPayload s.toUTF8

def encodeList (items : List ByteArray) : ByteArray :=
  let payload := items.foldl (· ++ ·) ByteArray.empty
  let n := payload.size
  if n <= 55 then
    rlpByte (0xc0 + n.toUInt8) ++ payload
  else
    let lenBytes := natToBytes n
    let lenLen := lenBytes.size
    rlpByte (0xf7 + lenLen.toUInt8) ++ lenBytes ++ payload

def encodePayload : ByteArray :=
  encodeList [encodeNat expectedNumber, encodeString expectedText]

/-- Decode the fixed payload `[42, "hello"]` encoded as RLP.

This checks the byte layout directly instead of implementing a full generic
decoder, which keeps the first example small while still exercising RLP rules.
-/
def verifyPayload (data : ByteArray) : Except String Unit := do
  if data.size != 8 then
    throw s!"expected 8 bytes, got {data.size}"
  if data[0]! != 0xc7 then
    throw s!"expected list prefix 0xc7, got byte {data[0]!.toNat}"
  if data[1]! != 0x2a then
    throw s!"expected integer 42 (0x2a), got byte {data[1]!.toNat}"
  if data[2]! != 0x85 then
    throw s!"expected string length prefix 0x85, got byte {data[2]!.toNat}"
  let textBytes := data.extract 3 8
  if textBytes != expectedText.toUTF8 then
    throw s!"expected text \"{expectedText}\", got \"{String.fromUTF8! textBytes}\""
  Except.ok ()

partial def bytesToHexGo (data : ByteArray) (i : Nat) (acc : String) : String :=
  if i == data.size then
    acc
  else
    let hexDigit (n : Nat) : Char :=
      if n < 10 then Char.ofNat (n + 48) else Char.ofNat (n + 87)
    let b := data[i]!.toNat
    bytesToHexGo data (i + 1) (acc.push (hexDigit (b / 16)) |>.push (hexDigit (b % 16)))

def bytesToHex (data : ByteArray) : String :=
  bytesToHexGo data 0 ""

end Rlp

end Serialization
