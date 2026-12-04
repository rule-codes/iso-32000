public import ISO_32000_Shared
public import RFC_3986

extension ISO.`32000`.Action.Thread {

    public enum Bead: Sendable, Hashable {

        case index(Int)

        case reference(Int)
    }
}
