public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Action.Thread {

    public enum Bead: Sendable, Hashable {

        case index(Int)

        case reference(Int)
    }
}
