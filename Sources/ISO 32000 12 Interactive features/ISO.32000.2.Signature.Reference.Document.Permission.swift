import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Signature.Reference.Document {

    public enum Permission: Int, Sendable, Hashable, Codable, CaseIterable {

        case noChanges = 1

        case formFillingAndSigning = 2

        case formFillingSigningAndAnnotations = 3
    }
}
