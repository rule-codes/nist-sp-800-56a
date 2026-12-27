internal import CPU
public import NIST_FIPS_186
public import NIST_SP_800

extension NIST.SP.`800`.`56A`.ECC {
    public enum CDH {}
}

extension NIST.SP.`800`.`56A`.ECC.CDH {

    public static func secret(
        of key: NIST.FIPS.`186`.ECDSA.P256.PrivateKey,
        with point: NIST.FIPS.`186`.ECDSA.P256.PublicKey
    ) throws(NIST.FIPS.`186`.ECDSA.P256.Error) -> [UInt8] {
        let secret = try point.multiplied(by: key).x
        CPU.Secret.mark(secret.span.bytes)
        return secret
    }

    public static func secret(
        of key: NIST.FIPS.`186`.ECDSA.P384.PrivateKey,
        with point: NIST.FIPS.`186`.ECDSA.P384.PublicKey
    ) throws(NIST.FIPS.`186`.ECDSA.P384.Error) -> [UInt8] {
        let secret = try point.multiplied(by: key).x
        CPU.Secret.mark(secret.span.bytes)
        return secret
    }
}
