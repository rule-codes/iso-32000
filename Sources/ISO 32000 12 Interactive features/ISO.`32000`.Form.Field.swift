import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.Form {

    public struct Field: Sendable, Hashable {

        public var parent: Int?

        public var kids: [Int]?

        public var fieldType: Kind?

        public var partialName: String?

        public var alternateName: String?

        public var mappingName: String?

        public var flags: Options

        public var value: Value?

        public var defaultValue: Value?

        public var additionalActions: Int?

        public var content: Content

        public init(
            parent: Ordinal? = nil,
            kids: [Int]? = nil,
            fieldType: Kind? = nil,
            partialName: String? = nil,
            alternateName: String? = nil,
            mappingName: String? = nil,
            value: Value? = nil,
            defaultValue: Value? = nil,
            additionalActions: Ordinal? = nil,
            content: Content,
            flags: Options = []
        ) {
            self.parent = parent.map { Int(bitPattern: $0) }
            self.kids = kids
            self.fieldType = fieldType
            self.partialName = partialName
            self.alternateName = alternateName
            self.mappingName = mappingName
            self.flags = flags
            self.value = value
            self.defaultValue = defaultValue
            self.additionalActions = additionalActions.map { Int(bitPattern: $0) }
            self.content = content
        }

        @available(*, deprecated, message: "takes parent: Ordinal, additionalActions: Ordinal")
        @_disfavoredOverload
        public init(
            parent: (some BinaryInteger)? = Int?.none,
            kids: [Int]? = nil,
            fieldType: Kind? = nil,
            partialName: String? = nil,
            alternateName: String? = nil,
            mappingName: String? = nil,
            value: Value? = nil,
            defaultValue: Value? = nil,
            additionalActions: (some BinaryInteger)? = Int?.none,
            content: Content,
            flags: Options = []
        ) {
            self.parent = parent.map { Int(clamping: $0) }
            self.kids = kids
            self.fieldType = fieldType
            self.partialName = partialName
            self.alternateName = alternateName
            self.mappingName = mappingName
            self.flags = flags
            self.value = value
            self.defaultValue = defaultValue
            self.additionalActions = additionalActions.map { Int(clamping: $0) }
            self.content = content
        }
    }
}
