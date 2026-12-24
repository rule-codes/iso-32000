public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Geospatial {

    public struct Points: Sendable, Hashable {

        public var names: [Name]

        public var xpts: [[Value]]

        public init(names: [Name], xpts: [[Value]]) {
            self.names = names
            self.xpts = xpts
        }
    }
}
