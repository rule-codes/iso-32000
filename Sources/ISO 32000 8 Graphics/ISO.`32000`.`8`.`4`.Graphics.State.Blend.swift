import Geometry
public import ISO_32000_3_Terms_and_definitions
import Interval
import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State {

    public struct Blend {
        public var mode: Blend.Mode

        public init(
            mode: Blend.Mode
        ) {
            self.mode = mode
        }
    }
}
