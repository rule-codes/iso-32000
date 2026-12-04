public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State.Blend {

    public enum Mode: String, Sendable, Codable, Hashable, CaseIterable {
        case normal = "Normal"

        case multiply = "Multiply"

        case screen = "Screen"

        case overlay = "Overlay"

        case darken = "Darken"

        case lighten = "Lighten"

        case colorDodge = "ColorDodge"

        case colorBurn = "ColorBurn"

        case hardLight = "HardLight"

        case softLight = "SoftLight"

        case difference = "Difference"

        case exclusion = "Exclusion"

        case hue = "Hue"

        case saturation = "Saturation"

        case color = "Color"

        case luminosity = "Luminosity"
    }
}
