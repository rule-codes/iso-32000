import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.`2`.Form.Field {

    public struct Choice: Sendable, Hashable {

        public var flags: Options

        public var options: [Option]

        public var topIndex: Int?

        public var defaultAppearance: String?

        public var quadding: ISO.`32000`.`2`.Form.Quadding

        public init(
            flags: Options = [],
            options: [Option] = [],
            topIndex: Ordinal? = nil,
            defaultAppearance: String? = nil,
            quadding: ISO.`32000`.`2`.Form.Quadding = .left
        ) {
            self.flags = flags
            self.options = options
            self.topIndex = topIndex.map { Int(bitPattern: $0) }
            self.defaultAppearance = defaultAppearance
            self.quadding = quadding
        }
    }
}
