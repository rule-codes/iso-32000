import Byte
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
public import ISO_32000_3_Terms_and_definitions
import Ownership

extension ISO.`32000`.`9`.`6`.Font {

    public struct Times: Sendable {
        private init() {}
    }
}

extension ISO.`32000`.`9`.`6`.Font.Times {

    public static let regular = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .timesRoman,
        resourceName: .f5,
        metrics: .timesRoman,
        pitch: .variable,
        weight: .regular,
        style: .normal,
        family: .times
    )

    public static let bold = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .timesBold,
        resourceName: .f6,
        metrics: .timesBold,
        pitch: .variable,
        weight: .bold,
        style: .normal,
        family: .times
    )

    public static let italic = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .timesItalic,
        resourceName: .f7,
        metrics: .timesRoman,
        pitch: .variable,
        weight: .regular,
        style: .italic,
        family: .times
    )

    public static let boldItalic = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .timesBoldItalic,
        resourceName: .f8,
        metrics: .timesBold,
        pitch: .variable,
        weight: .bold,
        style: .italic,
        family: .times
    )
}
