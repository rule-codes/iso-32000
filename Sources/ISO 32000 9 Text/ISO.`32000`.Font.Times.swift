import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
import Ownership

extension ISO.`32000`.Font {

    public struct Times: Sendable {
        private init() {}
    }
}

extension ISO.`32000`.Font.Times {

    public static let regular = ISO.`32000`.Font(
        baseFontName: .timesRoman,
        resourceName: .f5,
        metrics: .timesRoman,
        pitch: .varied,
        weight: .regular,
        style: .normal,
        family: .times
    )

    public static let bold = ISO.`32000`.Font(
        baseFontName: .timesBold,
        resourceName: .f6,
        metrics: .timesBold,
        pitch: .varied,
        weight: .bold,
        style: .normal,
        family: .times
    )

    public static let italic = ISO.`32000`.Font(
        baseFontName: .timesItalic,
        resourceName: .f7,
        metrics: .timesRoman,
        pitch: .varied,
        weight: .regular,
        style: .italic,
        family: .times
    )

    public static let boldItalic = ISO.`32000`.Font(
        baseFontName: .timesBoldItalic,
        resourceName: .f8,
        metrics: .timesBold,
        pitch: .varied,
        weight: .bold,
        style: .italic,
        family: .times
    )
}

extension ISO.`32000`.Font.Times: Swift.Equatable {}
extension ISO.`32000`.Font.Times: Swift.Hashable {}
