public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Action.Launch.Windows {

    public enum Operation: String, Sendable, Hashable, Codable, CaseIterable {

        case open

        case print
    }
}
