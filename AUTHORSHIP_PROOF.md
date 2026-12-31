# Cryptographic Authorship Commitment & Zero-Knowledge Origin Proof

This repository was published anonymously. To ensure that the original author can **irrefutably prove authorship at any future date**—while leaking **zero** personally identifying information while anonymous, and preventing any third party from falsely claiming authorship—this release embeds a one-way cryptographic preimage commitment bound directly to `AXIOMS.txt`.

---

## 1. Genesis Cryptographic Commitment Digests

The original author holds offline a high-entropy UTF-8 preimage file (`PREIMAGE`, normalized with `
` line endings and a trailing `
`) containing the author's private identity statement, a 256-bit cryptographic random nonce (`>= 64` hex characters), and the canonical `AXIOMS.txt` digest below:

- **Bound `AXIOMS.txt` SHA-256:** `f97e4187e86137d7daeb997fce40bcf1b18d32f4c92613c79ee6f16becbabe1d`
- **COMMITMENT_SHA256:** `6118e54ba034a74dd5d65fc8fad3583278b40624ad22512a82f4fb31548986dc`
- **COMMITMENT_SHA3_256:** `6407928afa36b82b7d6b28290eef7e1e8f66bc2c6481337d1b78fc49162980a3`
- **COMMITMENT_SHA512:** `06d5564603f16901ece319c11280354e4701864bb2e84cc1b58778ba6044a2f70e15179873ab97613d953018d68bab3ddf6cbf1be594852f8421ff290c0c37a3`

Because `SHA-256`, `SHA3-256`, and `SHA-512` are collision-resistant and preimage-resistant one-way functions (`2^256` security), **no person on Earth can construct a matching preimage without possessing the original offline secret**, and **nothing about the author's identity can be inferred from the digests prior to voluntary disclosure**.

---

## 2. How Anyone Can Verify an Authorship Reveal in One Command

If the author ever chooses to publish the offline preimage file (e.g., `revealed_preimage.txt`), anyone can verify it immediately using standard command-line tools or the included zero-dependency verifier:

```bash
python verify_integrity.py --verify-author-file revealed_preimage.txt
```

Or directly via standard `sha256sum` / Python one-liner:

```bash
python -c "import hashlib; d=open('revealed_preimage.txt','rb').read().replace(b'\r\n',b'\n').strip()+b'\n'; print(hashlib.sha256(d).hexdigest())"
```

A match against `COMMITMENT_SHA256` (`6118e54ba034a74dd5d65fc8fad3583278b40624ad22512a82f4fb31548986dc`) recorded in the timestamped Git commit history mathematically proves original authorship.
