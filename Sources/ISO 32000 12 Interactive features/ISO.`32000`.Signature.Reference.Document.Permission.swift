import Byte
import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Signature.Reference.Document {

    public enum Permission: Int, Sendable, Hashable, Codable, CaseIterable {

        case noChanges = 1

        case formFillingAndSigning = 2

        case formFillingSigningAndAnnotations = 3
    }
}
