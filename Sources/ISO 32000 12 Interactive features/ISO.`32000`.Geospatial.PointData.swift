public import ISO_32000_Shared

extension ISO.`32000`.Geospatial {

    public struct PointData: Sendable, Hashable {

        public var names: [Name]

        public var xpts: [[Value]]

        public init(names: [Name], xpts: [[Value]]) {
            self.names = names
            self.xpts = xpts
        }
    }
}
