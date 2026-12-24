import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field {

    public enum Content: Sendable, Hashable {

        case button(Button)

        case text(Text)

        case choice(Choice)

        case signature(Signature)

        case container
    }
}
