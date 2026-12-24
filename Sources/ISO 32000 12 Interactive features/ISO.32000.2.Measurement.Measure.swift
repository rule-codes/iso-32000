import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Measurement {

    public struct Measure: Sendable, Hashable {

        public var content: Content

        public init(content: Content) {
            self.content = content
        }
    }
}
