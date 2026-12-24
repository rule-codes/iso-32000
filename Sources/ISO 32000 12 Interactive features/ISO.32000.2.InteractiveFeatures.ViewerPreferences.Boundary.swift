public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences {

    public enum Boundary: String, Sendable, Hashable, Codable, CaseIterable {

        case mediaBox = "MediaBox"

        case cropBox = "CropBox"

        case bleedBox = "BleedBox"

        case trimBox = "TrimBox"

        case artBox = "ArtBox"
    }
}
