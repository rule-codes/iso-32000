public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`12`.`2`.Print {

    public enum Duplex: String, Sendable, Hashable, Codable, CaseIterable {

        case simplex = "Simplex"

        case duplexFlipShortEdge = "DuplexFlipShortEdge"

        case duplexFlipLongEdge = "DuplexFlipLongEdge"
    }
}
