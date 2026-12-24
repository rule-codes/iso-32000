public import Geometry
public import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Annotation {

    public struct Link: Sendable, Hashable {

        public var target: Target

        public var highlightMode: HighlightMode

        public var quadPoints: [Geometry<Double, ISO.`32000`.`2`.UserSpace>.Quadrilateral]?

        public init(
            target: Target,
            highlightMode: HighlightMode = .invert,
            quadPoints: [Geometry<Double, ISO.`32000`.`2`.UserSpace>.Quadrilateral]? = nil
        ) {
            self.target = target
            self.highlightMode = highlightMode
            self.quadPoints = quadPoints
        }

        public init(uri: IETF.RFC.`3986`.URI, highlightMode: HighlightMode = .invert) {
            self.target = .uri(uri)
            self.highlightMode = highlightMode
            self.quadPoints = nil
        }

        public init(destination: ISO.`32000`.`2`.Destination, highlightMode: HighlightMode = .invert) {
            self.target = .destination(destination)
            self.highlightMode = highlightMode
            self.quadPoints = nil
        }
    }
}
