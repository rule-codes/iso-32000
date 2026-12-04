import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
import Ownership

extension ISO.`32000`.`9`.`6`.Font {

    public struct ZapfDingbats: Sendable {
        private init() {}
    }
}

extension ISO.`32000`.`9`.`6`.Font.ZapfDingbats {

    public static let regular = ISO.`32000`.`9`.`6`.Font(
        baseFontName: .zapfDingbats,
        resourceName: .f14,
        metrics: .zapfDingbats,
        pitch: .variable,
        weight: .regular,
        style: .normal,
        family: .zapfDingbats
    )
}
