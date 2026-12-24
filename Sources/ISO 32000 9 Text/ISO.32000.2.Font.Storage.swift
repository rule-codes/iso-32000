import Byte
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
import Ownership

extension ISO.`32000`.`2`.Font {

    struct Storage: Sendable {
        let baseFontName: ISO.`32000`.`2`.COS.Name
        let resourceName: ISO.`32000`.`2`.COS.Name
        let metrics: ISO.`32000`.`2`.Font.Metrics
        let isMonospaced: Bool
        let weight: Weight
        let style: Style
        let family: Family
        let embeddedSource: ISO.`32000`.`2`.Font.Embedded?
    }
}
