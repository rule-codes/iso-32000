public import Byte
import Cardinal
import ISO_32000_8_Graphics
public import ISO_32000_Annex_D
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`9`.`8`.Metrics {

    public struct Glyph: Sendable {
        let scalar: UnicodeScalar
        let metrics: ISO.`32000`.`9`.`8`.Metrics
    }
}

extension ISO.`32000`.`9`.`8`.Metrics.Glyph {

    public var width: ISO.`32000`.FontDesign.Width {
        get throws(ISO.`32000`.Unencodable) { try metrics.glyphWidth(for: scalar) }
    }

    public func width(
        atSize fontSize: ISO.`32000`.UserSpace.Size<1>
    ) throws(ISO.`32000`.Unencodable) -> ISO.`32000`.UserSpace.Width {
        try width.scaled(by: fontSize, unitsPerEm: Cardinal(UInt(clamping: metrics.unitsPerEm)))
    }
}
