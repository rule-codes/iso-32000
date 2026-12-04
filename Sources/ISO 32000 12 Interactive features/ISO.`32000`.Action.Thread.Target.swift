public import ISO_32000_Shared
public import RFC_3986

extension ISO.`32000`.Action.Thread {

    public enum Target: Sendable, Hashable {

        case index(Int)

        case title(String)

        case reference(Int)
    }
}
