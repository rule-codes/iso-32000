public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`12`.`2`.Print {

    public enum Scaling: String, Sendable, Hashable, Codable, CaseIterable {

        case none = "None"

        case appDefault = "AppDefault"
    }
}
