internal import Binary
public import Byte
public import ISO_32000_7_Syntax
public import ISO_32000_Shared
import Synchronization

extension ISO.`32000`.`8`.`9`.Image {

    public enum Filter: Sendable, Hashable {

        case dctDecode

        case flateDecode
    }
}
