import Geometry
public import ISO_32000_Shared
import Interval
import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State {

    public enum FunctionType: Int, Sendable, Codable, Hashable {
        case sampled = 0

        case exponentialInterpolation = 2

        case stitching = 3

        case postScriptCalculator = 4
    }
}
