import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.Form {

    public struct AcroForm: Sendable, Hashable {

        public var fields: [Int]

        public var needAppearances: Bool

        public var sigFlags: SigOptions

        public var calculationOrder: [Int]?

        public var defaultResources: Int?

        public var defaultAppearance: String?

        public var defaultQuadding: Quadding?

        public init(
            fields: [Int],
            needAppearances: Bool = false,
            calculationOrder: [Int]? = nil,
            defaultResources: Ordinal? = nil,
            defaultAppearance: String? = nil,
            defaultQuadding: Quadding? = nil,
            sigFlags: SigOptions = []
        ) {
            self.fields = fields
            self.needAppearances = needAppearances
            self.sigFlags = sigFlags
            self.calculationOrder = calculationOrder
            self.defaultResources = defaultResources.map { Int(bitPattern: $0) }
            self.defaultAppearance = defaultAppearance
            self.defaultQuadding = defaultQuadding
        }

        @available(*, deprecated, message: "takes defaultResources: Ordinal")
        @_disfavoredOverload
        public init(
            fields: [Int],
            needAppearances: Bool = false,
            calculationOrder: [Int]? = nil,
            defaultResources: (some BinaryInteger)? = Int?.none,
            defaultAppearance: String? = nil,
            defaultQuadding: Quadding? = nil,
            sigFlags: SigOptions = []
        ) {
            self.fields = fields
            self.needAppearances = needAppearances
            self.sigFlags = sigFlags
            self.calculationOrder = calculationOrder
            self.defaultResources = defaultResources.map { Int(clamping: $0) }
            self.defaultAppearance = defaultAppearance
            self.defaultQuadding = defaultQuadding
        }
    }
}
