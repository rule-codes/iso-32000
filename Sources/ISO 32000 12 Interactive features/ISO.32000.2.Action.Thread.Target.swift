import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action.Thread {

    public enum Target: Sendable, Hashable {

        case index(Int)

        case title(String)

        case reference(Int)
    }
}
