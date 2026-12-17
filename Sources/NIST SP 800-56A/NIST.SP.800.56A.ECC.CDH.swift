public import NIST_FIPS_186_5
public import NIST_SP_800

extension NIST.SP.`800`.`56A`.ECC {
    @frozen public enum CDH {}
}

extension NIST.SP.`800`.`56A`.ECC.CDH {

    public static func secret(
        of key: NIST.FIPS.`186`.`5`.ECDSA.P256.PrivateKey,
        with point: NIST.FIPS.`186`.`5`.ECDSA.P256.PublicKey
    ) throws(NIST.FIPS.`186`.`5`.ECDSA.P256.Error) -> [UInt8] {
        try point.multiplied(by: key).x
    }
}
