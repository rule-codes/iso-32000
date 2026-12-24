import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field.Text {

    public struct Options: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.`2`.Form.Field.Text.Options {

    public static let multiline = ISO.`32000`.`2`.Form.Field.Text.Options(rawValue: 1 << 12)

    public static let password = ISO.`32000`.`2`.Form.Field.Text.Options(rawValue: 1 << 13)

    public static let fileSelect = ISO.`32000`.`2`.Form.Field.Text.Options(rawValue: 1 << 20)

    public static let doNotSpellCheck = ISO.`32000`.`2`.Form.Field.Text.Options(rawValue: 1 << 22)

    public static let doNotScroll = ISO.`32000`.`2`.Form.Field.Text.Options(rawValue: 1 << 23)

    public static let comb = ISO.`32000`.`2`.Form.Field.Text.Options(rawValue: 1 << 24)

    public static let richText = ISO.`32000`.`2`.Form.Field.Text.Options(rawValue: 1 << 25)
}
