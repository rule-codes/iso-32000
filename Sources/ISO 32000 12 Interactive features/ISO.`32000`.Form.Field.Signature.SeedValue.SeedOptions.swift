public import ISO_32000_Shared
public import RFC_3986

extension ISO.`32000`.Form.Field.Signature.SeedValue {

    public struct SeedOptions: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.Form.Field.Signature.SeedValue.SeedOptions {

    public static let filter = ISO.`32000`.Form.Field.Signature.SeedValue.SeedOptions(
        rawValue: 1 << 0
    )

    public static let subFilter = ISO.`32000`.Form.Field.Signature.SeedValue.SeedOptions(
        rawValue: 1 << 1
    )

    public static let version = ISO.`32000`.Form.Field.Signature.SeedValue.SeedOptions(
        rawValue: 1 << 2
    )

    public static let reasons = ISO.`32000`.Form.Field.Signature.SeedValue.SeedOptions(
        rawValue: 1 << 3
    )

    public static let legalAttestation = ISO.`32000`.Form.Field.Signature.SeedValue.SeedOptions(
        rawValue: 1 << 4
    )

    public static let addRevInfo = ISO.`32000`.Form.Field.Signature.SeedValue.SeedOptions(
        rawValue: 1 << 5
    )

    public static let digestMethod = ISO.`32000`.Form.Field.Signature.SeedValue.SeedOptions(
        rawValue: 1 << 6
    )
}
