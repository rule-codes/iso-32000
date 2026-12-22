import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
import Ownership

extension ISO.`32000`.Font {

    public struct Helvetica: Sendable {
        private init() {}
    }
}

extension ISO.`32000`.Font.Helvetica {

    public static let regular = ISO.`32000`.Font(
        baseFontName: .helvetica,
        resourceName: .f1,
        metrics: .helvetica,
        pitch: .varied,
        weight: .regular,
        style: .normal,
        family: .helvetica
    )

    public static let bold = ISO.`32000`.Font(
        baseFontName: .helveticaBold,
        resourceName: .f2,
        metrics: .helveticaBold,
        pitch: .varied,
        weight: .bold,
        style: .normal,
        family: .helvetica
    )

    public static let oblique = ISO.`32000`.Font(
        baseFontName: .helveticaOblique,
        resourceName: .f3,
        metrics: .helvetica,
        pitch: .varied,
        weight: .regular,
        style: .oblique,
        family: .helvetica
    )

    public static let boldOblique = ISO.`32000`.Font(
        baseFontName: .helveticaBoldOblique,
        resourceName: .f4,
        metrics: .helveticaBold,
        pitch: .varied,
        weight: .bold,
        style: .oblique,
        family: .helvetica
    )
}

extension ISO.`32000`.Font.Helvetica: Swift.Equatable {}
extension ISO.`32000`.Font.Helvetica: Swift.Hashable {}
