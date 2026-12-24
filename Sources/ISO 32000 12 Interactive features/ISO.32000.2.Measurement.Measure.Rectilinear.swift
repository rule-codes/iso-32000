import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Measurement.Measure {

    public struct Rectilinear: Sendable, Hashable {

        public var scaleRatio: String

        public var x: [ISO.`32000`.`2`.Measurement.Format]

        public var y: [ISO.`32000`.`2`.Measurement.Format]?

        public var distance: [ISO.`32000`.`2`.Measurement.Format]

        public var area: [ISO.`32000`.`2`.Measurement.Format]

        public var angle: [ISO.`32000`.`2`.Measurement.Format]?

        public var slope: [ISO.`32000`.`2`.Measurement.Format]?

        public var origin: Origin?

        public var cyx: Double?

        public init(
            scaleRatio: String,
            x: [ISO.`32000`.`2`.Measurement.Format],
            y: [ISO.`32000`.`2`.Measurement.Format]? = nil,
            distance: [ISO.`32000`.`2`.Measurement.Format],
            area: [ISO.`32000`.`2`.Measurement.Format],
            angle: [ISO.`32000`.`2`.Measurement.Format]? = nil,
            slope: [ISO.`32000`.`2`.Measurement.Format]? = nil,
            origin: Origin? = nil,
            cyx: Double? = nil
        ) {
            self.scaleRatio = scaleRatio
            self.x = x
            self.y = y
            self.distance = distance
            self.area = area
            self.angle = angle
            self.slope = slope
            self.origin = origin
            self.cyx = cyx
        }
    }
}
