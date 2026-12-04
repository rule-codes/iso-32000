public import Byte
public import ISO_32000_7_Syntax
public import ISO_32000_Shared

extension ISO.`32000`.DigitalSignature.SignatureReference.URParams {

    public struct EmbeddedFileRights: OptionSet, Sendable, Hashable {
        public let rawValue: Int
        public init(rawValue: Int) { self.rawValue = rawValue }
    }
}

extension ISO.`32000`.DigitalSignature.SignatureReference.URParams.EmbeddedFileRights {
    public static let create = ISO.`32000`.DigitalSignature.SignatureReference.URParams
        .EmbeddedFileRights(rawValue: 1 << 0)
    public static let delete = ISO.`32000`.DigitalSignature.SignatureReference.URParams
        .EmbeddedFileRights(rawValue: 1 << 1)
    public static let modify = ISO.`32000`.DigitalSignature.SignatureReference.URParams
        .EmbeddedFileRights(rawValue: 1 << 2)
    public static let `import` = ISO.`32000`.DigitalSignature.SignatureReference.URParams
        .EmbeddedFileRights(rawValue: 1 << 3)
}
