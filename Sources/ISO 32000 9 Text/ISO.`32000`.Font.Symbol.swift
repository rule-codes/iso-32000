import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
import Ownership

extension ISO.`32000`.Font {

    public struct Symbol: Sendable {
        private init() {}
    }
}

extension ISO.`32000`.Font.Symbol {

    public static let regular = ISO.`32000`.Font(
        baseFontName: .symbol,
        resourceName: .f13,
        metrics: .symbol,
        pitch: .varied,
        weight: .regular,
        style: .normal,
        family: .symbol
    )
}

extension ISO.`32000`.Font.Symbol: Swift.Equatable {}
extension ISO.`32000`.Font.Symbol: Swift.Hashable {}
