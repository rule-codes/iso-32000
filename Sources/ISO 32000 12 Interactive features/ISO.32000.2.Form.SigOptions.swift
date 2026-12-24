import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form {

    public struct SigOptions: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.`2`.Form.SigOptions {

    public static let signaturesExist = ISO.`32000`.`2`.Form.SigOptions(rawValue: 1 << 0)

    public static let appendOnly = ISO.`32000`.`2`.Form.SigOptions(rawValue: 1 << 1)
}
