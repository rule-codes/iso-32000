public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State.Line.Dash {

    public struct Pattern: Sendable, Codable, Hashable {
        public var array: [Double]

        public var phase: Double

        public init(array: [Double] = [], phase: Double = 0) {
            self.array = array
            self.phase = phase
        }
    }
}

extension ISO.`32000`.`8`.`4`.Graphics.State.Line.Dash.Pattern {
    public static let solid = ISO.`32000`.`8`.`4`.Graphics.State.Line.Dash.Pattern(
        array: [],
        phase: 0
    )
}
