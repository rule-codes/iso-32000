public import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field.Signature.Seed {

    public struct CertConstraints: Sendable, Hashable {

        public var subject: [String]?

        public var issuer: [String]?

        public var oid: [String]?

        public var url: IETF.RFC.`3986`.URI?

        public init(
            subject: [String]? = nil,
            issuer: [String]? = nil,
            oid: [String]? = nil,
            url: IETF.RFC.`3986`.URI? = nil
        ) {
            self.subject = subject
            self.issuer = issuer
            self.oid = oid
            self.url = url
        }
    }
}
