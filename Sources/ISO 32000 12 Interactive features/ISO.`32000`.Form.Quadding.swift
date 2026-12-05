public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Form {

    public enum Quadding: Int, Sendable, Hashable, Codable, CaseIterable {

        case left = 0

        case center = 1

        case right = 2
    }
}
