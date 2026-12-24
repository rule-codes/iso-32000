import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Label.Entry {

    public enum Style: String, Sendable, Codable, CaseIterable {

        case decimal = "D"

        case romanUpper = "R"

        case romanLower = "r"

        case letterUpper = "A"

        case letterLower = "a"
    }
}
