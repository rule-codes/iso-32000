public import ISO_32000_3_Terms_and_definitions
public import Ordinal
import IETF_RFC_3986

extension ISO.`32000`.`12`.`5`.Annotation.Widget {

    public struct AppearanceCharacteristics: Sendable, Hashable {

        public var rotation: Int

        public var borderColor: ISO.`32000`.`12`.`5`.Annotation.Color?

        public var backgroundColor: ISO.`32000`.`12`.`5`.Annotation.Color?

        public var normalCaption: String?

        public var rolloverCaption: String?

        public var alternateCaption: String?

        public var normalIcon: Int?

        public var rolloverIcon: Int?

        public var alternateIcon: Int?

        public var iconFit: ISO.`32000`.Form.Field.Button.Fit?

        public var textPosition: ISO.`32000`.Form.Field.Button.TextPosition

        public init(
            rotation: some BinaryInteger = Int.zero,
            borderColor: ISO.`32000`.`12`.`5`.Annotation.Color? = nil,
            backgroundColor: ISO.`32000`.`12`.`5`.Annotation.Color? = nil,
            normalCaption: String? = nil,
            rolloverCaption: String? = nil,
            alternateCaption: String? = nil,
            normalIcon: Ordinal? = nil,
            rolloverIcon: Ordinal? = nil,
            alternateIcon: Ordinal? = nil,
            iconFit: ISO.`32000`.Form.Field.Button.Fit? = nil,
            textPosition: ISO.`32000`.Form.Field.Button.TextPosition = .captionOnly
        ) {
            self.rotation = Int(clamping: rotation)
            self.borderColor = borderColor
            self.backgroundColor = backgroundColor
            self.normalCaption = normalCaption
            self.rolloverCaption = rolloverCaption
            self.alternateCaption = alternateCaption
            self.normalIcon = normalIcon.map { Int(bitPattern: $0) }
            self.rolloverIcon = rolloverIcon.map { Int(bitPattern: $0) }
            self.alternateIcon = alternateIcon.map { Int(bitPattern: $0) }
            self.iconFit = iconFit
            self.textPosition = textPosition
        }

        @available(*, deprecated, message: "takes normalIcon: Ordinal, rolloverIcon: Ordinal, alternateIcon: Ordinal")
        @_disfavoredOverload
        public init(
            rotation: some BinaryInteger = Int.zero,
            borderColor: ISO.`32000`.`12`.`5`.Annotation.Color? = nil,
            backgroundColor: ISO.`32000`.`12`.`5`.Annotation.Color? = nil,
            normalCaption: String? = nil,
            rolloverCaption: String? = nil,
            alternateCaption: String? = nil,
            normalIcon: (some BinaryInteger)? = Int?.none,
            rolloverIcon: (some BinaryInteger)? = Int?.none,
            alternateIcon: (some BinaryInteger)? = Int?.none,
            iconFit: ISO.`32000`.Form.Field.Button.Fit? = nil,
            textPosition: ISO.`32000`.Form.Field.Button.TextPosition = .captionOnly
        ) {
            self.rotation = Int(clamping: rotation)
            self.borderColor = borderColor
            self.backgroundColor = backgroundColor
            self.normalCaption = normalCaption
            self.rolloverCaption = rolloverCaption
            self.alternateCaption = alternateCaption
            self.normalIcon = normalIcon.map { Int(clamping: $0) }
            self.rolloverIcon = rolloverIcon.map { Int(clamping: $0) }
            self.alternateIcon = alternateIcon.map { Int(clamping: $0) }
            self.iconFit = iconFit
            self.textPosition = textPosition
        }
    }
}
