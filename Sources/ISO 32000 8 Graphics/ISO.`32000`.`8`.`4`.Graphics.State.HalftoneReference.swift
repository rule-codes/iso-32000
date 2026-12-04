public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State {

    public struct HalftoneReference: Sendable, Hashable {
        public var type: HalftoneType

        public init(type: HalftoneType) {
            self.type = type
        }
    }
}
