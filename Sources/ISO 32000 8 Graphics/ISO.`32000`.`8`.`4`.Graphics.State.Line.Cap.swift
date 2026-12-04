public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State.Line {

    public enum Cap: Int, Sendable, Codable, Hashable, CaseIterable {
        case butt = 0

        case round = 1

        case projectingSquare = 2
    }
}
