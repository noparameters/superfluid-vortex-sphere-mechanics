#!/usr/bin/env python3
"""
verify_integrity.py
===================
Zero-dependency integrity, 3D physics self-test, and cryptographic authorship reveal verifier.

Usage:
  1. Verify all repository file SHA-256 checksums + run 3D physics kernel audit:
       python verify_integrity.py

  2. Verify a revealed authorship preimage string or file against AUTHORSHIP_PROOF.md:
       python verify_integrity.py --verify-author-file path/to/revealed_preimage.txt
"""
import argparse
import hashlib
import os
import re
import sys
sys.dont_write_bytecode = True

HERE = os.path.dirname(os.path.abspath(__file__))


def sha256_file(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def verify_manifest() -> bool:
    manifest_path = os.path.join(HERE, "CHECKSUMS_SHA256.txt")
    if not os.path.exists(manifest_path):
        print("[FAIL] Missing CHECKSUMS_SHA256.txt")
        return False

    checked = 0
    with open(manifest_path, "r", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("=") or line.startswith("#"):
                continue
            parts = line.split("  ", 1)
            if len(parts) != 2 or len(parts[0]) != 64:
                continue
            exp_hash, rel_path = parts[0].strip(), parts[1].strip()
            full_path = os.path.join(HERE, rel_path.replace("/", os.sep))
            if not os.path.exists(full_path):
                print(f"[FAIL] Missing file: {rel_path}")
                return False
            got_hash = sha256_file(full_path)
            if got_hash != exp_hash:
                print(f"[FAIL] Hash mismatch on {rel_path}: expected {exp_hash}, got {got_hash}")
                return False
            checked += 1

    print(f"[PASS] Verified SHA-256 integrity of all {checked} tracked files in CHECKSUMS_SHA256.txt.")
    return True


def verify_author_preimage(preimage_bytes: bytes) -> bool:
    proof_md = open(os.path.join(HERE, "AUTHORSHIP_PROOF.md"), "r", encoding="utf-8").read()
    m256 = re.search(r"COMMITMENT_SHA256\*?:\*?\*?\s*`([0-9a-f]{64})`", proof_md)
    m3   = re.search(r"COMMITMENT_SHA3_256\*?:\*?\*?\s*`([0-9a-f]{64})`", proof_md)
    if not m256 or not m3:
        print("[FAIL] Could not parse commitment hashes from AUTHORSHIP_PROOF.md")
        return False

    # Normalize CRLF -> LF before hashing so cross-platform text reveals always match
    norm = preimage_bytes.replace(b"\r\n", b"\n").replace(b"\r", b"\n").strip() + b"\n"
    got_256 = hashlib.sha256(norm).hexdigest()
    got_3   = hashlib.sha3_256(norm).hexdigest()

    print(f"  Expected COMMITMENT_SHA256   : {m256.group(1)}")
    print(f"  Computed SHA-256(preimage)   : {got_256}")
    print(f"  Expected COMMITMENT_SHA3_256 : {m3.group(1)}")
    print(f"  Computed SHA3-256(preimage)  : {got_3}")

    if got_256 == m256.group(1) and got_3 == m3.group(1):
        print("\n[AUTHENTICATED] Cryptographic authorship preimage MATCHES the genesis commitment!")
        return True
    print("\n[REJECTED] Preimage does NOT match AUTHORSHIP_PROOF.md.")
    return False


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--verify-author-file", help="Path to revealed secret preimage file to verify authorship")
    args = ap.parse_args()

    if args.verify_author_file:
        raw = open(args.verify_author_file, "rb").read()
        ok = verify_author_preimage(raw)
        sys.exit(0 if ok else 1)

    ok_m = verify_manifest()
    sys.path.insert(0, HERE)
    import axiomatic_kernel
    ok_k = axiomatic_kernel.run_self_test()
    sys.exit(0 if (ok_m and ok_k) else 1)


if __name__ == "__main__":
    main()
