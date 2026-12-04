public import ISO_32000_Shared
import RFC_3986

extension ISO.`32000`.Form.Field {

    public struct Signature: Sendable, Hashable {

        public var signatureValue: Int?

        public var seedValue: ISO.`32000`.Form.Field.Signature.Seed?

        public var lock: Lock?

        public init(
            signatureValue: Int? = nil,
            seedValue: ISO.`32000`.Form.Field.Signature.Seed? = nil,
            lock: Lock? = nil
        ) {
            self.signatureValue = signatureValue
            self.seedValue = seedValue
            self.lock = lock
        }
    }
}
