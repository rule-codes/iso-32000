import Geometry
public import ISO_32000_3_Terms_and_definitions
import Interval
import Numeric
import Quantizer

extension ISO.`32000`.`2`.Graphics.State {

    public struct Blend {
        public var mode: Blend.Mode

        public init(
            mode: Blend.Mode
        ) {
            self.mode = mode
        }
    }
}

extension ISO.`32000`.`2`.Graphics.State.Blend: Swift.Sendable {}
extension ISO.`32000`.`2`.Graphics.State.Blend: Swift.Equatable {}
extension ISO.`32000`.`2`.Graphics.State.Blend: Swift.Hashable {}
