public import Geometry
import ISO_32000_8_Graphics
public import ISO_32000_Shared

extension ISO.`32000`.Measurement.Measure {

    public struct Rectilinear: Sendable, Hashable {

        public var scaleRatio: String

        public var x: [ISO.`32000`.Measurement.NumberFormat]

        public var y: [ISO.`32000`.Measurement.NumberFormat]?

        public var distance: [ISO.`32000`.Measurement.NumberFormat]

        public var area: [ISO.`32000`.Measurement.NumberFormat]

        public var angle: [ISO.`32000`.Measurement.NumberFormat]?

        public var slope: [ISO.`32000`.Measurement.NumberFormat]?

        public var origin: Origin?

        public var cyx: Double?

        public init(
            scaleRatio: String,
            x: [ISO.`32000`.Measurement.NumberFormat],
            y: [ISO.`32000`.Measurement.NumberFormat]? = nil,
            distance: [ISO.`32000`.Measurement.NumberFormat],
            area: [ISO.`32000`.Measurement.NumberFormat],
            angle: [ISO.`32000`.Measurement.NumberFormat]? = nil,
            slope: [ISO.`32000`.Measurement.NumberFormat]? = nil,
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
