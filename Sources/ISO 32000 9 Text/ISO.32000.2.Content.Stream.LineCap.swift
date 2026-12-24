import Binary
import Byte
import Geometry
public import ISO
public import ISO_32000
import ISO_32000_Annex_D
import ISO_9899
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Content.Stream {

    public enum LineCap: Int, Sendable {
        case butt = 0
        case round = 1
        case square = 2
    }
}
