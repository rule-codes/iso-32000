import Byte
import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Signature.Reference.Field {

    public enum Action: String, Sendable, Hashable, Codable, CaseIterable {

        case all = "All"

        case include = "Include"

        case exclude = "Exclude"
    }
}
