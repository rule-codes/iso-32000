import Geometry
import ISO_32000_8_Graphics
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Measurement.Measure {

    public struct Geospatial: Sendable, Hashable {

        public var geoMeasure: ISO.`32000`.Geospatial.Measure?

        public init(geoMeasure: ISO.`32000`.Geospatial.Measure? = nil) {
            self.geoMeasure = geoMeasure
        }
    }
}
