public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Action.GoTo.Embedded.Target {

    public enum Relation: String, Sendable, Hashable, Codable, CaseIterable {

        case parent = "P"

        case child = "C"
    }
}
