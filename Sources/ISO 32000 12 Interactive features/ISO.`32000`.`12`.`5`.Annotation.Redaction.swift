public import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`12`.`5`.Annotation {

    public struct Redaction: Sendable, Hashable {

        public var quadPoints: [Geometry<Double, ISO.`32000`.UserSpace>.Quadrilateral]?

        public var interiorColor: Color?

        public var overlayText: String?

        public var repeatText: Bool

        public var quadding: ISO.`32000`.`12`.`5`.Annotation.Text.Free.Quadding

        public init(
            quadPoints: [Geometry<Double, ISO.`32000`.UserSpace>.Quadrilateral]? = nil,
            interiorColor: Color? = nil,
            overlayText: String? = nil,
            repeatText: Bool = false,
            quadding: ISO.`32000`.`12`.`5`.Annotation.Text.Free.Quadding = .leftJustified
        ) {
            self.quadPoints = quadPoints
            self.interiorColor = interiorColor
            self.overlayText = overlayText
            self.repeatText = repeatText
            self.quadding = quadding
        }
    }
}
