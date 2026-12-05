import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.Signature.Dictionary {

    public enum Kind: String, Sendable, Hashable, Codable, CaseIterable {

        case sig = "Sig"

        case docTimeStamp = "DocTimeStamp"
    }
}

extension ISO.`32000`.Signature.Dictionary {

    @available(*, deprecated, renamed: "Kind")
    public typealias DictionaryType = Kind
}
