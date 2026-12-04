import Byte
import ISO_32000_7_Syntax
public import ISO_32000_Shared

extension ISO.`32000`.Signature.Dictionary {

    public enum DictionaryType: String, Sendable, Hashable, Codable, CaseIterable {

        case sig = "Sig"

        case docTimeStamp = "DocTimeStamp"
    }
}
