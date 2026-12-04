public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State.Rendering {

    public enum Intent: String, Sendable, Codable, Hashable, CaseIterable {
        case relativeColorimetric = "RelativeColorimetric"

        case absoluteColorimetric = "AbsoluteColorimetric"

        case saturation = "Saturation"

        case perceptual = "Perceptual"
    }
}
