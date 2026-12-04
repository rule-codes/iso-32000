public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State {

    public enum Color: Sendable, Hashable {
        case gray(Double)

        case rgb(r: Double, g: Double, b: Double)

        case cmyk(c: Double, m: Double, y: Double, k: Double)
    }
}

extension ISO.`32000`.`8`.`4`.Graphics.State.Color {
    public static let black = ISO.`32000`.`8`.`4`.Graphics.State.Color.gray(0)

    public static let white = ISO.`32000`.`8`.`4`.Graphics.State.Color.gray(1)
}
