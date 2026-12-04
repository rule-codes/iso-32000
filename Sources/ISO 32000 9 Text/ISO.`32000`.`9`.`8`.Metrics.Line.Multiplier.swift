import Byte
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`9`.`8`.Metrics.Line {

    public struct Multiplier: Sendable {
        public let value: Double

        public init(_ value: Double) {
            self.value = value
        }
    }
}
