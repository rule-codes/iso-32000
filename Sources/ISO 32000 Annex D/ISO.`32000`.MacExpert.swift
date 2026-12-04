public import Byte
public import ISO_32000_Shared

extension ISO.`32000` {

    @frozen
    public struct MacExpert<Source: Swift::Collection> where Source.Element == Byte {
        public let source: Source

        @inlinable
        public init(_ source: Source) {
            self.source = source
        }
    }
}

extension ISO.`32000`.MacExpert {

    @inlinable
    public var isValid: Bool {
        source.allSatisfy { ISO.`32000`.MacExpertEncoding.decode($0) != nil }
    }
}
