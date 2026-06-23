use rlp::{Rlp, RlpStream};
use std::env;
use std::fs;
use std::path::PathBuf;
use std::process;

const EXPECTED_NUMBER: u64 = 42;
const EXPECTED_TEXT: &str = "hello";

fn data_path() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .join("..")
        .join("data.rlp")
}

fn encode_payload() -> Vec<u8> {
    let mut stream = RlpStream::new_list(2);
    stream
        .append(&EXPECTED_NUMBER)
        .append(&EXPECTED_TEXT);
    stream.out().to_vec()
}

fn decode_payload(bytes: &[u8]) -> Result<(), String> {
    let rlp = Rlp::new(bytes);
    if !rlp.is_list() {
        return Err("expected top-level RLP list".into());
    }

    let items: Vec<Rlp<'_>> = rlp.iter().collect();
    if items.len() != 2 {
        return Err(format!("expected 2 list items, got {}", items.len()));
    }

    let number: u64 = items[0]
        .as_val()
        .map_err(|err| format!("failed to decode number: {err}"))?;
    let text: String = items[1]
        .as_val()
        .map_err(|err| format!("failed to decode text: {err}"))?;

    if number != EXPECTED_NUMBER {
        return Err(format!(
            "expected number {EXPECTED_NUMBER}, got {number}"
        ));
    }
    if text != EXPECTED_TEXT {
        return Err(format!("expected text \"{EXPECTED_TEXT}\", got \"{text}\""));
    }

    Ok(())
}

fn encode() {
    let path = data_path();
    let bytes = encode_payload();
    fs::write(&path, &bytes).unwrap_or_else(|err| {
        eprintln!("failed to write {}: {err}", path.display());
        process::exit(1);
    });
    println!(
        "wrote {} ({} bytes): {}",
        path.display(),
        bytes.len(),
        hex::encode(&bytes)
    );
}

fn decode() {
    let path = data_path();
    let bytes = fs::read(&path).unwrap_or_else(|err| {
        eprintln!("failed to read {}: {err}", path.display());
        process::exit(1);
    });
    decode_payload(&bytes).unwrap_or_else(|err| {
        eprintln!("decode check failed: {err}");
        process::exit(1);
    });
    println!("decoded {} and verified [{EXPECTED_NUMBER}, \"{EXPECTED_TEXT}\"]", path.display());
}

fn usage() -> ! {
    eprintln!("usage: {} <encode|decode>", env::args().next().unwrap_or_default());
    process::exit(1);
}

fn main() {
    match env::args().nth(1).as_deref() {
        Some("encode") => encode(),
        Some("decode") => decode(),
        _ => usage(),
    }
}

mod hex {
    pub fn encode(bytes: &[u8]) -> String {
        bytes.iter().map(|b| format!("{b:02x}")).collect()
    }
}
