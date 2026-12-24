import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action.Execute {

    public struct Command: Sendable, Hashable {

        public var type: Kind

        public var name: String?

        public var argument: String?

        public init(type: Kind, name: String? = nil, argument: String? = nil) {
            self.type = type
            self.name = name
            self.argument = argument
        }
    }
}
