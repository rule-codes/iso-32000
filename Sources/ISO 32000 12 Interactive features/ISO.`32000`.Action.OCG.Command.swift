public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Action.OCG {

    public enum Command: String, Sendable, Hashable, Codable, CaseIterable {

        case on = "ON"

        case off = "OFF"

        case toggle = "Toggle"
    }
}
