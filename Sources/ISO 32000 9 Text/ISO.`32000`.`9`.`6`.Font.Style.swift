import Byte
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
public import ISO_32000_3_Terms_and_definitions
import Ownership

extension ISO.`32000`.`9`.`6`.Font {

    public enum Style: Sendable, Hashable {
        case normal
        case italic
        case oblique
    }
}
