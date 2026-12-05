import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import IETF_RFC_3986
import IETF_RFC_5646

extension ISO.`32000`.`12`.`5`.Annotation.Poly {

    public enum Intent: String, Sendable, Hashable, Codable, CaseIterable {

        case polygonCloud = "PolygonCloud"

        case polyLineDimension = "PolyLineDimension"

        case polygonDimension = "PolygonDimension"
    }
}
