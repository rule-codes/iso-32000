public import Cardinal
import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Form.Field {

    public struct Text: Sendable, Hashable {

        public var flags: Options

        public var maxLength: Int?

        public var defaultAppearance: String?

        public var quadding: ISO.`32000`.Form.Quadding

        public var richText: String?

        public var defaultStyle: String?

        public init(
            flags: Options = [],
            maxLength: Cardinal? = nil,
            defaultAppearance: String? = nil,
            quadding: ISO.`32000`.Form.Quadding = .left,
            richText: String? = nil,
            defaultStyle: String? = nil
        ) {
            self.flags = flags
            self.maxLength = maxLength.map { Int(clamping: $0) }
            self.defaultAppearance = defaultAppearance
            self.quadding = quadding
            self.richText = richText
            self.defaultStyle = defaultStyle
        }

        @available(*, deprecated, message: "takes maxLength: Cardinal")
        @_disfavoredOverload
        public init(
            flags: Options = [],
            maxLength: (some BinaryInteger)? = Int?.none,
            defaultAppearance: String? = nil,
            quadding: ISO.`32000`.Form.Quadding = .left,
            richText: String? = nil,
            defaultStyle: String? = nil
        ) {
            self.flags = flags
            self.maxLength = maxLength.map { Int(clamping: $0) }
            self.defaultAppearance = defaultAppearance
            self.quadding = quadding
            self.richText = richText
            self.defaultStyle = defaultStyle
        }
    }
}
