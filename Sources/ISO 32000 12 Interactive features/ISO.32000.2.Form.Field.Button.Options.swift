import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field.Button {

    public struct Options: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.`2`.Form.Field.Button.Options {

    public static let noToggleToOff = ISO.`32000`.`2`.Form.Field.Button.Options(rawValue: 1 << 14)

    public static let radio = ISO.`32000`.`2`.Form.Field.Button.Options(rawValue: 1 << 15)

    public static let pushbutton = ISO.`32000`.`2`.Form.Field.Button.Options(rawValue: 1 << 16)

    public static let radiosInUnison = ISO.`32000`.`2`.Form.Field.Button.Options(rawValue: 1 << 25)
}
