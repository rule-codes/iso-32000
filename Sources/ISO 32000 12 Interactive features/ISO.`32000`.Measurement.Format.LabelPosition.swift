import Geometry
import ISO_32000_8_Graphics
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Measurement.Format {

    public enum LabelPosition: String, Sendable, Hashable, Codable, CaseIterable {

        case suffix = "S"

        case prefix = "P"
    }
}
