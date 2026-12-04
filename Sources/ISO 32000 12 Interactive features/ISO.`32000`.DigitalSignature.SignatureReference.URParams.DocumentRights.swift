public import Byte
public import ISO_32000_7_Syntax
public import ISO_32000_Shared

extension ISO.`32000`.DigitalSignature.SignatureReference.URParams {

    public struct DocumentRights: OptionSet, Sendable, Hashable {
        public let rawValue: Int
        public init(rawValue: Int) { self.rawValue = rawValue }
    }
}

extension ISO.`32000`.DigitalSignature.SignatureReference.URParams.DocumentRights {

    public static let fullSave = ISO.`32000`.DigitalSignature.SignatureReference.URParams
        .DocumentRights(rawValue: 1 << 0)
}
