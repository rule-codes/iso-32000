import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action.Hide {

    public enum Target: Sendable, Equatable, Hashable, Codable {

        case annotation(Int)

        case field(String)

        case multiple([Target])
    }
}
