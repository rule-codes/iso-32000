public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics
import Space

extension ISO.`32000`.`2`.Text.Font {

    public struct Reference: Sendable, Equatable, Hashable {

        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

#if !hasFeature(Embedded)
    extension ISO.`32000`.`2`.Text.Font.Reference: Codable {}
#endif
