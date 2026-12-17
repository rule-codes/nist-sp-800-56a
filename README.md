# nist-sp-800-56a

Use this package when two parties agree on a shared secret with elliptic curve Diffie-Hellman over P-256, such as the key exchange of TLS 1.3 with the group `secp256r1`. Make a `` NIST.FIPS.`186`.`5`.ECDSA.P256.PrivateKey `` from 32 random bytes and send its `publicKey`. When the peer's point comes back, make a `` NIST.FIPS.`186`.`5`.ECDSA.P256.PublicKey `` from it and call `` NIST.SP.`800`.`56A`.ECC.CDH.secret(of:with:) ``. It gives the shared secret Z of 32 bytes. Both key types come from nist-fips-186-5. The primitive is written here in Swift, with no cryptography library under it.

## Laws

- `secret(of:with:)` is the ECC CDH primitive of NIST SP 800-56A revision 3, section 5.7.1.2: Z is the x coordinate of the product of the private scalar and the peer's point, as 32 big-endian bytes. P-256 has cofactor 1, so the cofactor of the primitive is 1.
- It agrees with each of the 25 P-256 vectors of the NIST CAVP test of the KAS ECC CDH primitive.
- A peer's point is refused unless it is on the curve: `PublicKey` checks that when it is made. A product at infinity throws `infinity`.
- The multiplication is the one of nist-fips-186-5, which takes the same steps for every scalar.
- It derives no keys. A key derivation function, such as HKDF in TLS 1.3, takes Z from here.
