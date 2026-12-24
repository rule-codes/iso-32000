import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation {

    public enum NavigatorLayout: String, Sendable, Hashable, Codable, CaseIterable {

        case details = "D"

        case tile = "T"

        case hidden = "H"

        case filmStrip = "FilmStrip"

        case freeForm = "FreeForm"

        case linear = "Linear"

        case tree = "Tree"
    }
}
