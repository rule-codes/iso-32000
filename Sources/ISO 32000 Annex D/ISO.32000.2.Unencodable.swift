public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2` {

    public struct Unencodable: Swift.Error, Sendable, Hashable {

        public let scalars: [Unicode.Scalar]

        public init(_ scalars: [Unicode.Scalar]) {
            self.scalars = scalars
        }
    }
}
