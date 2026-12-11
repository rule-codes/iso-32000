import Byte
import Geometry
import IEC_61966
import IETF_RFC_3986
import IETF_RFC_4648
import IETF_RFC_5646
import ISO_32000_9_Text
import Ownership
import Standard_Library_Extensions

extension ISO.`32000`.Writer {

    public enum Error: Swift::Error, Sendable, Hashable {

        case pageOutOfRange(index: Int, pageCount: Int)

        case unsupportedAnnotation(ISO.`32000`.Annotation.Subtype)

        case invalidName(String)
    }
}
