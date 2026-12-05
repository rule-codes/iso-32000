public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Form.Field.Signature.Lock {

    public enum Action: String, Sendable, Hashable, Codable, CaseIterable {

        case all = "All"

        case include = "Include"

        case exclude = "Exclude"
    }
}
