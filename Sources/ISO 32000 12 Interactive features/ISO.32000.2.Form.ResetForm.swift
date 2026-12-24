import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form {

    public struct ResetForm: Sendable, Hashable {

        public var fields: [String]?

        public var exclude: Bool

        public init(fields: [String]? = nil, exclude: Bool = false) {
            self.fields = fields
            self.exclude = exclude
        }
    }
}
