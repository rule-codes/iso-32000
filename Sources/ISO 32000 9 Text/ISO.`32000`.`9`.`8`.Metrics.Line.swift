import Byte
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`9`.`8`.Metrics {

    public struct Line: Sendable {
        let metrics: ISO.`32000`.`9`.`8`.Metrics
    }
}

extension ISO.`32000`.`9`.`8`.Metrics.Line {

    public var height: Multiplier {
        let h = metrics.ascender.underlying - metrics.descender.underlying
        return Multiplier(Double(h) / Double(metrics.unitsPerEm))
    }

    public var normal: Multiplier {
        let h =
            metrics.ascender.underlying - metrics.descender.underlying
            + metrics.leading.underlying
        return Multiplier(Double(h) / Double(metrics.unitsPerEm))
    }
}
