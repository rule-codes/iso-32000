internal import Binary
import Byte
import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions
import Synchronization

extension ISO.`32000`.`8`.`9`.Image {

    public enum Filter: Sendable, Hashable {

        case dctDecode

        case flateDecode
    }
}
