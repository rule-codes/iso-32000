import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Measurement.Format {

    public enum LabelPosition: String, Sendable, Hashable, Codable, CaseIterable {

        case suffix = "S"

        case prefix = "P"
    }
}
