public import Byte
public import ISO_32000_7_Syntax
public import ISO_32000_Shared
public import Ordinal

extension ISO.`32000`.Signature {

    public struct Dictionary: Sendable, Hashable {

        public var type: DictionaryType

        public var filter: String

        public var subFilter: SubFilter?

        public var contents: [Byte]

        public var cert: CertValue?

        public var byteRange: [ByteRangePair]?

        public var reference: [ISO.`32000`.Signature.Reference]?

        public var changes: Changes?

        public var name: String?

        public var signingTime: ISO.`32000`.`7`.`9`.`4`.Date?

        public var location: String?

        public var reason: String?

        public var contactInfo: String?

        public var handlerVersion: Int?

        public var formatVersion: Int

        public var propBuild: Int?

        public var propAuthTime: Int?

        public var propAuthType: AuthType?

        public init(
            type: DictionaryType = .sig,
            filter: String,
            subFilter: SubFilter? = nil,
            contents: [Byte],
            cert: CertValue? = nil,
            byteRange: [ByteRangePair]? = nil,
            reference: [ISO.`32000`.Signature.Reference]? = nil,
            changes: Changes? = nil,
            name: String? = nil,
            signingTime: ISO.`32000`.`7`.`9`.`4`.Date? = nil,
            location: String? = nil,
            reason: String? = nil,
            contactInfo: String? = nil,
            handlerVersion: Cardinal? = nil,
            formatVersion: Cardinal = 0,
            propBuild: Ordinal? = nil,
            propAuthTime: Cardinal? = nil,
            propAuthType: AuthType? = nil
        ) {
            self.type = type
            self.filter = filter
            self.subFilter = subFilter
            self.contents = contents
            self.cert = cert
            self.byteRange = byteRange
            self.reference = reference
            self.changes = changes
            self.name = name
            self.signingTime = signingTime
            self.location = location
            self.reason = reason
            self.contactInfo = contactInfo
            self.handlerVersion = handlerVersion.map { Int(clamping: $0) }
            self.formatVersion = Int(clamping: formatVersion)
            self.propBuild = propBuild.map { Int(bitPattern: $0) }
            self.propAuthTime = propAuthTime.map { Int(clamping: $0) }
            self.propAuthType = propAuthType
        }

        @available(*, deprecated, message: "takes handlerVersion: Cardinal, formatVersion: Cardinal, propBuild: Ordinal, propAuthTime: Cardinal")
        @_disfavoredOverload
        public init(
            type: DictionaryType = .sig,
            filter: String,
            subFilter: SubFilter? = nil,
            contents: [Byte],
            cert: CertValue? = nil,
            byteRange: [ByteRangePair]? = nil,
            reference: [ISO.`32000`.Signature.Reference]? = nil,
            changes: Changes? = nil,
            name: String? = nil,
            signingTime: ISO.`32000`.`7`.`9`.`4`.Date? = nil,
            location: String? = nil,
            reason: String? = nil,
            contactInfo: String? = nil,
            handlerVersion: (some BinaryInteger)? = Int?.none,
            formatVersion: some BinaryInteger = Int.zero,
            propBuild: (some BinaryInteger)? = Int?.none,
            propAuthTime: (some BinaryInteger)? = Int?.none,
            propAuthType: AuthType? = nil
        ) {
            self.type = type
            self.filter = filter
            self.subFilter = subFilter
            self.contents = contents
            self.cert = cert
            self.byteRange = byteRange
            self.reference = reference
            self.changes = changes
            self.name = name
            self.signingTime = signingTime
            self.location = location
            self.reason = reason
            self.contactInfo = contactInfo
            self.handlerVersion = handlerVersion.map { Int(clamping: $0) }
            self.formatVersion = Int(clamping: formatVersion)
            self.propBuild = propBuild.map { Int(clamping: $0) }
            self.propAuthTime = propAuthTime.map { Int(clamping: $0) }
            self.propAuthType = propAuthType
        }
    }
}
