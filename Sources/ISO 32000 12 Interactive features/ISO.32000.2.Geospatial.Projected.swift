public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Geospatial {

    public struct Projected: Sendable, Hashable {

        public var reference: CoordinateReference

        public init(reference: CoordinateReference) {
            self.reference = reference
        }
    }
}
