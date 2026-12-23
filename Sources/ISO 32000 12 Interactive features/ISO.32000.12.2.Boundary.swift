public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`12`.`2` {

    public enum Boundary: String, Sendable, Hashable, Codable, CaseIterable {

        case mediaBox = "MediaBox"

        case cropBox = "CropBox"

        case bleedBox = "BleedBox"

        case trimBox = "TrimBox"

        case artBox = "ArtBox"
    }
}
