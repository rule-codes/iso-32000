import Byte
public import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
public import ISO_32000_3_Terms_and_definitions
import Ownership

extension ISO.`32000`.`9`.`6`.Font {

    struct Storage: Sendable {
        let baseFontName: ISO.`32000`.`7`.`3`.COS.Name
        let resourceName: ISO.`32000`.`7`.`3`.COS.Name
        let metrics: ISO.`32000`.`9`.`8`.Metrics
        let isMonospaced: Bool
        let weight: Weight
        let style: Style
        let family: Family
        let embeddedSource: ISO.`32000`.`9`.`6`.Embedded?
    }
}
