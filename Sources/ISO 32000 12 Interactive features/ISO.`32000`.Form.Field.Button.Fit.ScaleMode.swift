public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Form.Field.Button.Fit {

    public enum ScaleMode: String, Sendable, Hashable, Codable, CaseIterable {

        case always = "A"

        case bigger = "B"

        case smaller = "S"

        case never = "N"
    }
}
