import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations {

    public enum LineEnding: String, Sendable, Hashable, Codable, CaseIterable {

        case square = "Square"

        case circle = "Circle"

        case diamond = "Diamond"

        case openArrow = "OpenArrow"

        case closedArrow = "ClosedArrow"

        case none = "None"

        case butt = "Butt"

        case rOpenArrow = "ROpenArrow"

        case rClosedArrow = "RClosedArrow"

        case slash = "Slash"
    }
}
