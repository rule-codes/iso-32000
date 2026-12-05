public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Form {

    public struct SigOptions: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.Form.SigOptions {

    public static let signaturesExist = ISO.`32000`.Form.SigOptions(rawValue: 1 << 0)

    public static let appendOnly = ISO.`32000`.Form.SigOptions(rawValue: 1 << 1)
}
