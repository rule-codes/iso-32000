import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Annotation {

    public struct Poly: Sendable, Hashable {

        public var kind: Kind

        public var vertices: [Double]

        public var startLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding?

        public var endLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding?

        public var interiorColor: Color?

        public var intent: Intent?

        public init(
            kind: Kind,
            vertices: [Double],
            startLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding? = nil,
            endLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding? = nil,
            interiorColor: Color? = nil,
            intent: Intent? = nil
        ) {
            self.kind = kind
            self.vertices = vertices
            self.startLineEnding = startLineEnding
            self.endLineEnding = endLineEnding
            self.interiorColor = interiorColor
            self.intent = intent
        }
    }
}
