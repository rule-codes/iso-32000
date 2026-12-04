import Byte
public import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.Signature {

    public struct VRI: Sendable, Hashable {

        public var cert: [Int]?

        public var crl: [Int]?

        public var ocsp: [Int]?

        public var createdTime: ISO.`32000`.`7`.`9`.`4`.Date?

        public var timestamp: Int?

        public init(
            cert: [Int]? = nil,
            crl: [Int]? = nil,
            ocsp: [Int]? = nil,
            createdTime: ISO.`32000`.`7`.`9`.`4`.Date? = nil,
            timestamp: Ordinal? = nil
        ) {
            self.cert = cert
            self.crl = crl
            self.ocsp = ocsp
            self.createdTime = createdTime
            self.timestamp = timestamp.map { Int(bitPattern: $0) }
        }

        @available(*, deprecated, message: "takes timestamp: Ordinal")
        @_disfavoredOverload
        public init(
            cert: [Int]? = nil,
            crl: [Int]? = nil,
            ocsp: [Int]? = nil,
            createdTime: ISO.`32000`.`7`.`9`.`4`.Date? = nil,
            timestamp: (some BinaryInteger)? = Int?.none
        ) {
            self.cert = cert
            self.crl = crl
            self.ocsp = ocsp
            self.createdTime = createdTime
            self.timestamp = timestamp.map { Int(clamping: $0) }
        }
    }
}
