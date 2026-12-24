public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.File {

    public struct Specification: Sendable, Hashable {

        public var text: Swift.String

        public init(_ text: Swift.String) {
            self.text = text
        }
    }
}

extension ISO.`32000`.`2`.File.Specification: ExpressibleByStringLiteral {

    public init(stringLiteral value: Swift.String) {
        self.init(value)
    }
}

extension ISO.`32000`.`2`.File.Specification: CustomStringConvertible {

    public var description: Swift.String { text }
}
