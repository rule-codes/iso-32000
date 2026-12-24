import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field.Signature {

    public struct Lock: Sendable, Hashable {

        public var action: Action

        public var fields: [String]?

        public init(action: Action, fields: [String]? = nil) {
            self.action = action
            self.fields = fields
        }
    }
}
