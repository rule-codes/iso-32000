import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations {

    public enum TabOrder: String, Sendable, Hashable, Codable, CaseIterable {

        case row = "R"

        case column = "C"

        case structure = "S"

        case annotationArray = "A"

        case widgets = "W"
    }
}
