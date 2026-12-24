import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Measurement.Measure {

    public enum Content: Sendable, Hashable {

        case rectilinear(Rectilinear)

        case geospatial(Geospatial)
    }
}
