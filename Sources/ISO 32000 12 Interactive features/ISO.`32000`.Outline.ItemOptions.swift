import Geometry
import IEC_61966
import ISO_32000_8_Graphics
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Outline {

    public struct ItemOptions: OptionSet, Sendable, Hashable {
        public let rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`32000`.Outline.ItemOptions {

    public static let italic = ISO.`32000`.Outline.ItemOptions(rawValue: 1 << 0)

    public static let bold = ISO.`32000`.Outline.ItemOptions(rawValue: 1 << 1)
}
