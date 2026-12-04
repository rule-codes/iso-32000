public import Geometry
import ISO_32000_8_Graphics
public import ISO_32000_Shared

extension ISO.`32000`.Measurement.Measure {

    public enum Content: Sendable, Hashable {

        case rectilinear(Rectilinear)

        case geospatial(Geospatial)
    }
}
