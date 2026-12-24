import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field {

    public struct Options: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.`2`.Form.Field.Options {

    public static let readOnly = ISO.`32000`.`2`.Form.Field.Options(rawValue: 1 << 0)

    public static let required = ISO.`32000`.`2`.Form.Field.Options(rawValue: 1 << 1)

    public static let noExport = ISO.`32000`.`2`.Form.Field.Options(rawValue: 1 << 2)
}
