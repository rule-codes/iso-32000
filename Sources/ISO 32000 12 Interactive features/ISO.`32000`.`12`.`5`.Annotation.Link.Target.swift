import Geometry
public import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`12`.`5`.Annotation.Link {

    public enum Target: Sendable, Hashable {

        case uri(IETF.RFC.`3986`.URI)

        case destination(ISO.`32000`.Destination)
    }
}
