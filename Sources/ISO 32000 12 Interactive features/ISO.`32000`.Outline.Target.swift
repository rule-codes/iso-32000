import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.Outline {

    public enum Target: Sendable {

        case destination(ISO.`32000`.Destination)

        case uri(ISO.`32000`.Action.URI)

        case named(ISO.`32000`.Action.Named)

        case javaScript(ISO.`32000`.Action.JavaScript)
    }
}

extension ISO.`32000`.Outline.Target: Swift.Equatable {}
extension ISO.`32000`.Outline.Target: Swift.Hashable {}
