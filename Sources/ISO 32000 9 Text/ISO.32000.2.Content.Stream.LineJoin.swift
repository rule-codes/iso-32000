import Binary
import Byte
import Geometry
public import ISO
public import ISO_32000
import ISO_32000_Annex_D
import ISO_9899
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Content.Stream {

    public enum LineJoin: Int, Sendable {
        case miter = 0
        case round = 1
        case bevel = 2
    }
}
