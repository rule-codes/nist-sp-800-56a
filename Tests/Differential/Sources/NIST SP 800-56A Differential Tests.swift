import Byte
import Cardinal
import Foundation
import NIST_SP_800_56A
import Test_Differential
import Testing

@Suite(.timeLimit(.minutes(120)))
struct `NIST SP 800-56A Differential Tests` {
    static let count = ProcessInfo.processInfo.environment["DIFFERENTIAL_INPUTS"].flatMap(UInt.init) ?? 10_000

    static let seed =
        ProcessInfo.processInfo.environment["DIFFERENTIAL_SEED"].flatMap(UInt64.init)
        ?? .random(in: .min ... .max)

    static let shards: UInt = 8

    static func property(_ name: String, shard: UInt) -> Test::Test.Property {
        let count = (Self.count + Self.shards - 1) / Self.shards
        let seed = Self.seed &+ UInt64(shard)
        print("\(name): \(count) inputs, shard \(shard) of \(Self.shards), seed \(Self.seed)")
        return Test::Test.Property(count: Cardinal(count), seed: seed)
    }

    @Test(arguments: 0..<shards)
    func `ECDH secrets on P-256 are libcrypto's`(shard: UInt) throws {
        typealias Curve = NIST.FIPS.`186`.ECDSA.P256
        let reference = try Test::Test.Differential.Libcrypto.Curve(.p256)
        try Test::Test.Differential.check(
            Self.property("ECDH P-256", shard: shard),
            on: Test::Test.Differential.inputs(length: 64)
        ) { input in
            guard let point = try? reference.`public`(of: Array(input[32...])),
                let key = try? Curve.PrivateKey(rawRepresentation: input[..<32].map(\.bitPattern)),
                let peer = try? Curve.PublicKey(uncompressed: point.map(\.bitPattern)),
                let secret = try? NIST.SP.`800`.`56A`.ECC.CDH.secret(of: key, with: peer)
            else { return [] }
            return secret.map { Byte(bitPattern: $0) }
        } against: { (input: [Byte]) throws(Test::Test.Differential.Libcrypto.Error) in
            guard let point = try reference.`public`(of: Array(input[32...])) else { return [] }
            return try reference.secret(of: Array(input[..<32]), with: point) ?? []
        }
    }

    @Test(arguments: 0..<shards)
    func `ECDH secrets on P-384 are libcrypto's`(shard: UInt) throws {
        typealias Curve = NIST.FIPS.`186`.ECDSA.P384
        let reference = try Test::Test.Differential.Libcrypto.Curve(.p384)
        try Test::Test.Differential.check(
            Self.property("ECDH P-384", shard: shard),
            on: Test::Test.Differential.inputs(length: 96)
        ) { input in
            guard let point = try? reference.`public`(of: Array(input[48...])),
                let key = try? Curve.PrivateKey(rawRepresentation: input[..<48].map(\.bitPattern)),
                let peer = try? Curve.PublicKey(uncompressed: point.map(\.bitPattern)),
                let secret = try? NIST.SP.`800`.`56A`.ECC.CDH.secret(of: key, with: peer)
            else { return [] }
            return secret.map { Byte(bitPattern: $0) }
        } against: { (input: [Byte]) throws(Test::Test.Differential.Libcrypto.Error) in
            guard let point = try reference.`public`(of: Array(input[48...])) else { return [] }
            return try reference.secret(of: Array(input[..<48]), with: point) ?? []
        }
    }
}
