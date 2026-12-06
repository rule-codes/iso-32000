import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`12`.`5`.Annotation {

    public struct Shape: Sendable, Hashable {

        public var kind: Kind

        public var interiorColor: Color?

        public var rectangleDifferences: RectangleDifferences?

        public init(
            kind: Kind,
            interiorColor: Color? = nil,
            rectangleDifferences: RectangleDifferences? = nil
        ) {
            self.kind = kind
            self.interiorColor = interiorColor
            self.rectangleDifferences = rectangleDifferences
        }
    }
}
