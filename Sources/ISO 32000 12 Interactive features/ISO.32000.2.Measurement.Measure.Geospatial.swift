import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Measurement.Measure {

    public struct Geospatial: Sendable, Hashable {

        public var geoMeasure: ISO.`32000`.`2`.Geospatial.Measure?

        public init(geoMeasure: ISO.`32000`.`2`.Geospatial.Measure? = nil) {
            self.geoMeasure = geoMeasure
        }
    }
}
