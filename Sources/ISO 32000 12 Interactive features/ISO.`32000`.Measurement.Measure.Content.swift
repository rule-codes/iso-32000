import Geometry
import ISO_32000_8_Graphics
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Measurement.Measure {

    public enum Content: Sendable, Hashable {

        case rectilinear(Rectilinear)

        case geospatial(Geospatial)
    }
}
