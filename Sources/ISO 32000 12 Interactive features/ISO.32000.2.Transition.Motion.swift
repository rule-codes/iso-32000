import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Transition {

    public enum Motion: String, Sendable, Codable {

        case inward = "I"

        case outward = "O"
    }
}
