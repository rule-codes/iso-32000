import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.`2`.Annotation.Widget {

    public struct AppearanceCharacteristics: Sendable, Hashable {

        public var rotation: Int

        public var borderColor: ISO.`32000`.`2`.Annotation.Color?

        public var backgroundColor: ISO.`32000`.`2`.Annotation.Color?

        public var normalCaption: String?

        public var rolloverCaption: String?

        public var alternateCaption: String?

        public var normalIcon: Int?

        public var rolloverIcon: Int?

        public var alternateIcon: Int?

        public var iconFit: ISO.`32000`.`2`.Form.Field.Button.Fit?

        public var textPosition: ISO.`32000`.`2`.Form.Field.Button.TextPosition

        public init(
            rotation: some BinaryInteger = Int.zero,
            borderColor: ISO.`32000`.`2`.Annotation.Color? = nil,
            backgroundColor: ISO.`32000`.`2`.Annotation.Color? = nil,
            normalCaption: String? = nil,
            rolloverCaption: String? = nil,
            alternateCaption: String? = nil,
            normalIcon: Ordinal? = nil,
            rolloverIcon: Ordinal? = nil,
            alternateIcon: Ordinal? = nil,
            iconFit: ISO.`32000`.`2`.Form.Field.Button.Fit? = nil,
            textPosition: ISO.`32000`.`2`.Form.Field.Button.TextPosition = .captionOnly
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
    }
}
