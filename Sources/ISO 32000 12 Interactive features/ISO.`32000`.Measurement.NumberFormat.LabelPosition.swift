public import Geometry
import ISO_32000_8_Graphics
public import ISO_32000_Shared

extension ISO.`32000`.Measurement.NumberFormat {

    public enum LabelPosition: String, Sendable, Hashable, Codable, CaseIterable {

        case suffix = "S"

        case prefix = "P"
    }
}
