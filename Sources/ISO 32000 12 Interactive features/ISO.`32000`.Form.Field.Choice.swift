public import ISO_32000_Shared
public import RFC_3986

extension ISO.`32000`.Form.Field {

    public struct Choice: Sendable, Hashable {

        public var flags: Options

        public var options: [Option]

        public var topIndex: Int?

        public var defaultAppearance: String?

        public var quadding: ISO.`32000`.Form.Quadding

        public init(
            flags: Options = [],
            options: [Option] = [],
            topIndex: Int? = nil,
            defaultAppearance: String? = nil,
            quadding: ISO.`32000`.Form.Quadding = .left
        ) {
            self.flags = flags
            self.options = options
            self.topIndex = topIndex
            self.defaultAppearance = defaultAppearance
            self.quadding = quadding
        }
    }
}
