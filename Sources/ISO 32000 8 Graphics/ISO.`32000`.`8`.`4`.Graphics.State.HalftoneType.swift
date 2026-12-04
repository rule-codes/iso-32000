public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State {

    public enum HalftoneType: Int, Sendable, Codable, Hashable {
        case type1 = 1

        case type5 = 5

        case type6 = 6

        case type10 = 10

        case type16 = 16
    }
}
