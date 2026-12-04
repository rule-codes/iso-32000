import Byte
import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Signature.Dictionary {

    public enum AuthType: String, Sendable, Hashable, Codable, CaseIterable {
        case pin = "PIN"
        case password = "Password"
        case fingerprint = "Fingerprint"
    }
}
