import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Signature.Reference {

    public enum TransformMethod: String, Sendable, Hashable, Codable, CaseIterable {

        case docMDP = "DocMDP"

        case ur = "UR"

        case fieldMDP = "FieldMDP"
    }
}
