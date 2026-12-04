public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State.Device {

    public struct Combined<TextState: Sendable>: Sendable {
        public var independent: Independent<TextState>
        public var dependent: Dependent
    }
}
