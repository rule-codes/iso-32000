import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field.Choice {

    public struct Options: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.`2`.Form.Field.Choice.Options {

    public static let combo = ISO.`32000`.`2`.Form.Field.Choice.Options(rawValue: 1 << 17)

    public static let edit = ISO.`32000`.`2`.Form.Field.Choice.Options(rawValue: 1 << 18)

    public static let sort = ISO.`32000`.`2`.Form.Field.Choice.Options(rawValue: 1 << 19)

    public static let multiSelect = ISO.`32000`.`2`.Form.Field.Choice.Options(rawValue: 1 << 21)

    public static let doNotSpellCheck = ISO.`32000`.`2`.Form.Field.Choice.Options(rawValue: 1 << 22)

    public static let commitOnSelChange = ISO.`32000`.`2`.Form.Field.Choice.Options(
        rawValue: 1 << 26
    )
}
