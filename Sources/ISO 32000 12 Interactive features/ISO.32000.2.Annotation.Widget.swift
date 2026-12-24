import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.`2`.Annotation {

    public struct Widget: Sendable, Hashable {

        public var highlightMode: HighlightMode

        public var appearanceCharacteristics: AppearanceCharacteristics?

        public var action: Int?

        public var additionalActions: Int?

        public var borderStyle: ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.Style?

        public init(
            highlightMode: HighlightMode = .invert,
            appearanceCharacteristics: AppearanceCharacteristics? = nil,
            action: Ordinal? = nil,
            additionalActions: Ordinal? = nil,
            borderStyle: ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.Style? = nil
        ) {
            self.highlightMode = highlightMode
            self.appearanceCharacteristics = appearanceCharacteristics
            self.action = action.map { Int(bitPattern: $0) }
            self.additionalActions = additionalActions.map { Int(bitPattern: $0) }
            self.borderStyle = borderStyle
        }
    }
}
