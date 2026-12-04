import Byte
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
public import ISO_32000_3_Terms_and_definitions
import Ownership

extension ISO.`32000`.`9`.`6`.Font {

    public struct Helvetica: Sendable {
        private init() {}
    }
}

extension ISO.`32000`.`9`.`6`.Font.Helvetica {

    public static let regular = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .helvetica,
        resourceName: .f1,
        metrics: .helvetica,
        pitch: .variable,
        weight: .regular,
        style: .normal,
        family: .helvetica
    )

    public static let bold = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .helveticaBold,
        resourceName: .f2,
        metrics: .helveticaBold,
        pitch: .variable,
        weight: .bold,
        style: .normal,
        family: .helvetica
    )

    public static let oblique = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .helveticaOblique,
        resourceName: .f3,
        metrics: .helvetica,
        pitch: .variable,
        weight: .regular,
        style: .oblique,
        family: .helvetica
    )

    public static let boldOblique = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .helveticaBoldOblique,
        resourceName: .f4,
        metrics: .helveticaBold,
        pitch: .variable,
        weight: .bold,
        style: .oblique,
        family: .helvetica
    )
}
