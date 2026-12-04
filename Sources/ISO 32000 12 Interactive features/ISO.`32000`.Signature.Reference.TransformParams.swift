import Byte
import ISO_32000_7_Syntax
public import ISO_32000_Shared

extension ISO.`32000`.Signature.Reference {

    public enum TransformParams: Sendable, Hashable {
        case docMDP(ISO.`32000`.Signature.Reference.Document)
        case ur(ISO.`32000`.Signature.Reference.Rights)
        case fieldMDP(ISO.`32000`.Signature.Reference.Field)
    }
}
