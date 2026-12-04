public import Geometry
import ISO_32000_8_Graphics
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.Measurement {

    public struct Viewport: Sendable, Hashable {

        public var bbox: ISO.`32000`.UserSpace.Rectangle

        public var name: String?

        public var measure: Measure?

        public var ptData: Int?

        public init(
            bbox: ISO.`32000`.UserSpace.Rectangle,
            name: String? = nil,
            measure: Measure? = nil,
            ptData: Ordinal? = nil
        ) {
            self.bbox = bbox
            self.name = name
            self.measure = measure
            self.ptData = ptData.map { Int(bitPattern: $0) }
        }

        @available(*, deprecated, message: "takes ptData: Ordinal")
        @_disfavoredOverload
        public init(
            bbox: ISO.`32000`.UserSpace.Rectangle,
            name: String? = nil,
            measure: Measure? = nil,
            ptData: (some BinaryInteger)? = Int?.none
        ) {
            self.bbox = bbox
            self.name = name
            self.measure = measure
            self.ptData = ptData.map { Int(clamping: $0) }
        }
    }
}
