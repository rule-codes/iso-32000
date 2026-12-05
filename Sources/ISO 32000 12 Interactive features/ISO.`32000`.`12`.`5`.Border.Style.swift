import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import IETF_RFC_3986
import IETF_RFC_5646

extension ISO.`32000`.`12`.`5`.Border {

    public struct Style: Sendable, Hashable {

        public var width: Double

        public var style: Kind

        public var dashArray: [Double]?

        public init(
            width: Double = 1,
            style: Kind = .solid,
            dashArray: [Double]? = nil
        ) {
            self.width = width
            self.style = style
            self.dashArray = dashArray
        }
    }
}

extension ISO.`32000`.`12`.`5`.Border.Style {

    public static let `default` = ISO.`32000`.`12`.`5`.Border.Style()
}
