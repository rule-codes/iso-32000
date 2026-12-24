import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Transition {

    public enum Dimension: String, Sendable, Codable {

        case horizontal = "H"

        case vertical = "V"
    }
}
