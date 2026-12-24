public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics
public import Space

extension ISO.`32000`.`2`.Text {

    public struct State: Sendable, Equatable, Hashable {

        public var characterSpacing: ISO.`32000`.`2`.TextSpace.Dx

        public var wordSpacing: ISO.`32000`.`2`.TextSpace.Dx

        public var horizontalScaling: Scale<1, Double>

        public var leading: ISO.`32000`.`2`.TextSpace.Dy

        public var font: Font.Reference?

        public var fontSize: ISO.`32000`.`2`.UserSpace.Size<1>?

        public var renderingMode: Rendering.Mode

        public var rise: ISO.`32000`.`2`.TextSpace.Dy

        public var knockout: Bool

        public init(
            characterSpacing: ISO.`32000`.`2`.TextSpace.Dx = .quantized(0),
            wordSpacing: ISO.`32000`.`2`.TextSpace.Dx = .quantized(0),
            horizontalScaling: Scale<1, Double> = 100,
            leading: ISO.`32000`.`2`.TextSpace.Dy = .quantized(0),
            font: Font.Reference? = nil,
            fontSize: ISO.`32000`.`2`.UserSpace.Size<1>? = nil,
            renderingMode: Rendering.Mode = .fill,
            rise: ISO.`32000`.`2`.TextSpace.Dy = .quantized(0),
            knockout: Bool = true
        ) {
            self.characterSpacing = characterSpacing
            self.wordSpacing = wordSpacing
            self.horizontalScaling = horizontalScaling
            self.leading = leading
            self.font = font
            self.fontSize = fontSize
            self.renderingMode = renderingMode
            self.rise = rise
            self.knockout = knockout
        }
    }
}

#if !hasFeature(Embedded)
    extension ISO.`32000`.`2`.Text.State: Codable {}
#endif
