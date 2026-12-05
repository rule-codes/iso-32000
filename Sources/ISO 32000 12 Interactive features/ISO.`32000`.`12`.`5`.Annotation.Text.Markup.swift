public import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import IETF_RFC_3986
import IETF_RFC_5646

extension ISO.`32000`.`12`.`5`.Annotation.Text {

    public struct Markup: Sendable, Hashable {

        public var kind: Kind

        public var quadPoints: [Geometry<Double, ISO.`32000`.UserSpace>.Quadrilateral]

        public init(kind: Kind, quadPoints: [Geometry<Double, ISO.`32000`.UserSpace>.Quadrilateral]) {
            self.kind = kind
            self.quadPoints = quadPoints
        }
    }
}
