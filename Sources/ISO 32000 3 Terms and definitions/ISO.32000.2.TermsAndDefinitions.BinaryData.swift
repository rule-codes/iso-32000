public import Byte

extension ISO.`32000`.`2`.TermsAndDefinitions {

    public struct `Binary data`<Source>
    where Source: Swift::Collection, Source.Element == Byte::Byte {
        public let source: Source
    }
}

extension ISO.`32000`.`2`.TermsAndDefinitions.`Binary data`: ExpressibleByArrayLiteral
where Source == [Byte::Byte] {
    public typealias ArrayLiteralElement = Byte::Byte

    public init(arrayLiteral elements: Byte::Byte...) {
        self.source = elements
    }
}
