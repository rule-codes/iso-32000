import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field {

    public enum Value: Sendable, Hashable {

        case text(String)

        case name(String)

        case array([String])

        case stream(Int)
    }
}
