public import ISO_32000_Shared
public import RFC_3986

extension ISO.`32000`.Action.RichMediaExecute {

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
