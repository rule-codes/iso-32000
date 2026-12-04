public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State {

    public enum ColorSpace: Sendable, Hashable {
        case deviceGray
        case deviceRGB
        case deviceCMYK

        case calGray
        case calRGB
        case lab
        case iccBased

        case indexed
        case pattern
        case separation
        case deviceN
    }
}
