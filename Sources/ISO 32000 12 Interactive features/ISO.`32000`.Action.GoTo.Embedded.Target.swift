import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.Action.GoTo.Embedded {

    public struct Target: Sendable, Hashable {

        public var relation: Relation

        public var name: String?

        public var pageNumber: Int?

        public var annotationIndex: Int?

        public var next: ISO.`32000`.Action.Box<Target>?

        public init(
            relation: Relation,
            name: String? = nil,
            pageNumber: Ordinal? = nil,
            annotationIndex: Ordinal? = nil,
            next: Target? = nil
        ) {
            self.relation = relation
            self.name = name
            self.pageNumber = pageNumber.map { Int(bitPattern: $0) }
            self.annotationIndex = annotationIndex.map { Int(bitPattern: $0) }
            self.next = next.map { ISO.`32000`.Action.Box($0) }
        }

        @available(*, deprecated, message: "takes pageNumber: Ordinal, annotationIndex: Ordinal")
        @_disfavoredOverload
        public init(
            relation: Relation,
            name: String? = nil,
            pageNumber: (some BinaryInteger)? = Int?.none,
            annotationIndex: (some BinaryInteger)? = Int?.none,
            next: Target? = nil
        ) {
            self.relation = relation
            self.name = name
            self.pageNumber = pageNumber.map { Int(clamping: $0) }
            self.annotationIndex = annotationIndex.map { Int(clamping: $0) }
            self.next = next.map { ISO.`32000`.Action.Box($0) }
        }
    }
}
