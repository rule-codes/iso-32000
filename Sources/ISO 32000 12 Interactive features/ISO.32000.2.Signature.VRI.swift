import Byte
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
public import Ordinal

extension ISO.`32000`.`2`.Signature {

    public struct VRI: Sendable, Hashable {

        public var cert: [Int]?

        public var crl: [Int]?

        public var ocsp: [Int]?

        public var createdTime: ISO.`32000`.`2`.Date?

        public var timestamp: Int?

        public init(
            cert: [Int]? = nil,
            crl: [Int]? = nil,
            ocsp: [Int]? = nil,
            createdTime: ISO.`32000`.`2`.Date? = nil,
            timestamp: Ordinal? = nil
        ) {
            self.cert = cert
            self.crl = crl
            self.ocsp = ocsp
            self.createdTime = createdTime
            self.timestamp = timestamp.map { Int(bitPattern: $0) }
        }
    }
}
