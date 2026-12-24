public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences {

    public enum NonFullScreenPageMode: String, Sendable, Hashable, Codable, CaseIterable {

        case useNone = "UseNone"

        case useOutlines = "UseOutlines"

        case useThumbs = "UseThumbs"

        case useOC = "UseOC"
    }
}
