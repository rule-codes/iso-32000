import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.Form.Field {

    public struct Signature: Sendable, Hashable {

        public var signatureValue: Int?

        public var seedValue: ISO.`32000`.Form.Field.Signature.Seed?

        public var lock: Lock?

        public init(
            signatureValue: Ordinal? = nil,
            seedValue: ISO.`32000`.Form.Field.Signature.Seed? = nil,
            lock: Lock? = nil
        ) {
            self.signatureValue = signatureValue.map { Int(bitPattern: $0) }
            self.seedValue = seedValue
            self.lock = lock
        }

        @available(*, deprecated, message: "takes signatureValue: Ordinal")
        @_disfavoredOverload
        public init(
            signatureValue: (some BinaryInteger)? = Int?.none,
            seedValue: ISO.`32000`.Form.Field.Signature.Seed? = nil,
            lock: Lock? = nil
        ) {
            self.signatureValue = signatureValue.map { Int(clamping: $0) }
            self.seedValue = seedValue
            self.lock = lock
        }
    }
}
