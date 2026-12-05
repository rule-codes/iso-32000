public import ISO_32000_3_Terms_and_definitions
public import Ordinal
import IETF_RFC_3986

extension ISO.`32000`.Form.Field {

    public struct Button: Sendable, Hashable {

        public var flags: Options

        public var normalCaption: String?

        public var rolloverCaption: String?

        public var downCaption: String?

        public var normalIcon: Int?

        public var rolloverIcon: Int?

        public var downIcon: Int?

        public var iconFit: ISO.`32000`.Form.Field.Button.Fit?

        public var textPosition: TextPosition

        public var options: [String]?

        public init(
            flags: Options = [],
            normalCaption: String? = nil,
            rolloverCaption: String? = nil,
            downCaption: String? = nil,
            normalIcon: Ordinal? = nil,
            rolloverIcon: Ordinal? = nil,
            downIcon: Ordinal? = nil,
            iconFit: ISO.`32000`.Form.Field.Button.Fit? = nil,
            textPosition: TextPosition = .captionOnly,
            options: [String]? = nil
        ) {
            self.flags = flags
            self.normalCaption = normalCaption
            self.rolloverCaption = rolloverCaption
            self.downCaption = downCaption
            self.normalIcon = normalIcon.map { Int(bitPattern: $0) }
            self.rolloverIcon = rolloverIcon.map { Int(bitPattern: $0) }
            self.downIcon = downIcon.map { Int(bitPattern: $0) }
            self.iconFit = iconFit
            self.textPosition = textPosition
            self.options = options
        }

        @available(*, deprecated, message: "takes normalIcon: Ordinal, rolloverIcon: Ordinal, downIcon: Ordinal")
        @_disfavoredOverload
        public init(
            flags: Options = [],
            normalCaption: String? = nil,
            rolloverCaption: String? = nil,
            downCaption: String? = nil,
            normalIcon: (some BinaryInteger)? = Int?.none,
            rolloverIcon: (some BinaryInteger)? = Int?.none,
            downIcon: (some BinaryInteger)? = Int?.none,
            iconFit: ISO.`32000`.Form.Field.Button.Fit? = nil,
            textPosition: TextPosition = .captionOnly,
            options: [String]? = nil
        ) {
            self.flags = flags
            self.normalCaption = normalCaption
            self.rolloverCaption = rolloverCaption
            self.downCaption = downCaption
            self.normalIcon = normalIcon.map { Int(clamping: $0) }
            self.rolloverIcon = rolloverIcon.map { Int(clamping: $0) }
            self.downIcon = downIcon.map { Int(clamping: $0) }
            self.iconFit = iconFit
            self.textPosition = textPosition
            self.options = options
        }
    }
}
