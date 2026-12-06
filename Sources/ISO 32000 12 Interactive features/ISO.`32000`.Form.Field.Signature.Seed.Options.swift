import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Form.Field.Signature.Seed {

    public struct Options: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.Form.Field.Signature.Seed.Options {

    public static let filter = ISO.`32000`.Form.Field.Signature.Seed.Options(
        rawValue: 1 << 0
    )

    public static let subFilter = ISO.`32000`.Form.Field.Signature.Seed.Options(
        rawValue: 1 << 1
    )

    public static let version = ISO.`32000`.Form.Field.Signature.Seed.Options(
        rawValue: 1 << 2
    )

    public static let reasons = ISO.`32000`.Form.Field.Signature.Seed.Options(
        rawValue: 1 << 3
    )

    public static let legalAttestation = ISO.`32000`.Form.Field.Signature.Seed.Options(
        rawValue: 1 << 4
    )

    public static let addRevInfo = ISO.`32000`.Form.Field.Signature.Seed.Options(
        rawValue: 1 << 5
    )

    public static let digestMethod = ISO.`32000`.Form.Field.Signature.Seed.Options(
        rawValue: 1 << 6
    )
}

extension ISO.`32000`.Form.Field.Signature.Seed {

    @available(*, deprecated, renamed: "Options")
    public typealias SeedOptions = Options
}
