import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import IETF_RFC_3986
import IETF_RFC_5646

extension ISO.`32000`.`12`.`5`.Annotation.Text {

    public struct Free: Sendable, Hashable {

        public var defaultAppearance: String

        public var quadding: Quadding

        public var intent: Intent

        public var calloutLine: [Double]?

        public var lineEnding: ISO.`32000`.`12`.`5`.LineEnding

        public init(
            defaultAppearance: String,
            quadding: Quadding = .leftJustified,
            intent: Intent = .freeText,
            calloutLine: [Double]? = nil,
            lineEnding: ISO.`32000`.`12`.`5`.LineEnding = .none
        ) {
            self.defaultAppearance = defaultAppearance
            self.quadding = quadding
            self.intent = intent
            self.calloutLine = calloutLine
            self.lineEnding = lineEnding
        }
    }
}
