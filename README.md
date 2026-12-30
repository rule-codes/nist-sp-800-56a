# nist-sp-800-56a

An independent implementation of NIST SP 800-56A. Not affiliated with, endorsed by or certified by NIST.

NIST SP 800-56A revision 3 in Swift: key agreement with elliptic curves.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/nist-sp-800-56a", branch: "main")`
- `.product(name: "NIST SP 800-56A", package: "nist-sp-800-56a")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `NIST SP 800-56A` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### NIST_SP_800_56A

- `NIST.SP.800.56A` (enum)
- `NIST.SP.800.56A.ECC` (enum)
- `NIST.SP.800.56A.ECC.CDH` (enum)
