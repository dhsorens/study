import Serialization.Rlp

open Serialization.Rlp

def dataPath : System.FilePath :=
  System.FilePath.mk ".." / "data.rlp"

def usage : IO Unit := do
  IO.eprintln "usage: serialization-lean <encode|decode>"
  IO.Process.exit 1

def encode : IO Unit := do
  let bytes := encodePayload
  IO.FS.writeBinFile dataPath bytes
  IO.println s!"wrote {dataPath} ({bytes.size} bytes): {bytesToHex bytes}"

def decode : IO Unit := do
  let bytes ← IO.FS.readBinFile dataPath
  match verifyPayload bytes with
  | Except.error err => do
    IO.eprintln s!"decode check failed: {err}"
    IO.Process.exit 1
  | Except.ok () =>
    IO.println s!"decoded {dataPath} and verified [{expectedNumber}, \"{expectedText}\"]"

def main (args : List String) : IO Unit :=
  match args with
  | ["encode"] => encode
  | ["decode"] => decode
  | _ => usage
