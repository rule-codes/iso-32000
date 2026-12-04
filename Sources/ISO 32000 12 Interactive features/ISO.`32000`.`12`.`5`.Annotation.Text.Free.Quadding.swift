import Geometry
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
public import ISO_32000_3_Terms_and_definitions
import RFC_3986
import RFC_5646

extension ISO.`32000`.`12`.`5`.Annotation.Text.Free {

    public enum Quadding: Int, Sendable, Hashable, Codable, CaseIterable {

        case leftJustified = 0

        case centered = 1

        case rightJustified = 2
    }
}
