import Geometry
public import ISO_32000_3_Terms_and_definitions
import Interval
import Numeric
import Quantizer

extension ISO.`32000`.`2`.Graphics.State.Rendering {

    public enum Intent: String, Sendable, Codable, Hashable, CaseIterable {
        case relativeColorimetric = "RelativeColorimetric"

        case absoluteColorimetric = "AbsoluteColorimetric"

        case saturation = "Saturation"

        case perceptual = "Perceptual"
    }
}
