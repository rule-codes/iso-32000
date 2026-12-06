import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`12`.`5`.Annotation {

    public enum Color: Sendable, Hashable {

        case transparent

        case gray(Double)

        case rgb(red: Double, green: Double, blue: Double)

        case cmyk(cyan: Double, magenta: Double, yellow: Double, black: Double)
    }
}

extension ISO.`32000`.`12`.`5`.Annotation.Color {

    public static func rgb(
        _ red: Double,
        _ green: Double,
        _ blue: Double
    ) -> ISO.`32000`.`12`.`5`.Annotation.Color {
        .rgb(red: red, green: green, blue: blue)
    }
}
