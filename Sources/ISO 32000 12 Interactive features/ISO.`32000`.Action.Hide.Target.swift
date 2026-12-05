public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Action.Hide {

    public enum Target: Sendable, Equatable, Hashable, Codable {

        case annotation(Int)

        case field(String)

        case multiple([Target])
    }
}
