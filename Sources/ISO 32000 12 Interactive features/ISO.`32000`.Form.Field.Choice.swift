import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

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
            topIndex: Ordinal? = nil,
            defaultAppearance: String? = nil,
            quadding: ISO.`32000`.Form.Quadding = .left
        ) {
            self.flags = flags
            self.options = options
            self.topIndex = topIndex.map { Int(bitPattern: $0) }
            self.defaultAppearance = defaultAppearance
            self.quadding = quadding
        }

        @available(*, deprecated, message: "takes topIndex: Ordinal")
        @_disfavoredOverload
        public init(
            flags: Options = [],
            options: [Option] = [],
            topIndex: (some BinaryInteger)? = Int?.none,
            defaultAppearance: String? = nil,
            quadding: ISO.`32000`.Form.Quadding = .left
        ) {
            self.flags = flags
            self.options = options
            self.topIndex = topIndex.map { Int(clamping: $0) }
            self.defaultAppearance = defaultAppearance
            self.quadding = quadding
        }
    }
}
