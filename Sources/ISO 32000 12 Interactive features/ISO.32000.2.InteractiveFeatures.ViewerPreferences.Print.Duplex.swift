public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Print {

    public enum Duplex: String, Sendable, Hashable, Codable, CaseIterable {

        case simplex = "Simplex"

        case duplexFlipShortEdge = "DuplexFlipShortEdge"

        case duplexFlipLongEdge = "DuplexFlipLongEdge"
    }
}
