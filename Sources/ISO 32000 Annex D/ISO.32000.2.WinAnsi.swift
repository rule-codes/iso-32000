public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2` {

    @frozen
    public struct WinAnsi<Source: Swift::Collection> where Source.Element == Byte {
        public let source: Source

        @inlinable
        public init(_ source: Source) {
            self.source = source
        }
    }
}

extension ISO.`32000`.`2`.WinAnsi {

    @inlinable
    public var isValid: Bool {
        source.allSatisfy { ISO.`32000`.`2`.WinAnsiEncoding.decode($0) != nil }
    }
}
