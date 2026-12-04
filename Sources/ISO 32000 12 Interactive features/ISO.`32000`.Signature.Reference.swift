import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
public import Ordinal

extension ISO.`32000`.Signature {

    public struct Reference: Sendable, Hashable {

        public var transformMethod: TransformMethod

        public var transformParams: TransformParams?

        public var data: Int?

        public var digestMethod: DigestMethod

        public init(
            transformMethod: TransformMethod,
            transformParams: TransformParams? = nil,
            data: Ordinal? = nil,
            digestMethod: DigestMethod
        ) {
            self.transformMethod = transformMethod
            self.transformParams = transformParams
            self.data = data.map { Int(bitPattern: $0) }
            self.digestMethod = digestMethod
        }

        @available(*, deprecated, message: "takes data: Ordinal")
        @_disfavoredOverload
        public init(
            transformMethod: TransformMethod,
            transformParams: TransformParams? = nil,
            data: (some BinaryInteger)? = Int?.none,
            digestMethod: DigestMethod
        ) {
            self.transformMethod = transformMethod
            self.transformParams = transformParams
            self.data = data.map { Int(clamping: $0) }
            self.digestMethod = digestMethod
        }
    }
}
