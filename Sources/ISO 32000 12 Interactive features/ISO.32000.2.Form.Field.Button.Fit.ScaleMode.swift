import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field.Button.Fit {

    public enum ScaleMode: String, Sendable, Hashable, Codable, CaseIterable {

        case always = "A"

        case bigger = "B"

        case smaller = "S"

        case never = "N"
    }
}
