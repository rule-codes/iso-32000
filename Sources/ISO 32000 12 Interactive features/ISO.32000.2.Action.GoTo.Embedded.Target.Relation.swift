import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action.GoTo.Embedded.Target {

    public enum Relation: String, Sendable, Hashable, Codable, CaseIterable {

        case parent = "P"

        case child = "C"
    }
}
