public import ISO_32000_3_Terms_and_definitions
public import IETF_RFC_3986

extension ISO.`32000`.Form {

    public struct Submit: Sendable, Hashable {

        public var url: IETF.RFC.`3986`.URI

        public var fields: [String]?

        public var flags: Options

        public init(url: IETF.RFC.`3986`.URI, fields: [String]? = nil, flags: Options = []) {
            self.url = url
            self.fields = fields
            self.flags = flags
        }
    }
}
