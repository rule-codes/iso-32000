public import Byte
public import ISO_32000_7_Syntax
public import ISO_32000_Shared

extension ISO.`32000`.DigitalSignature.SignatureReference.URParams {

    public struct FormRights: OptionSet, Sendable, Hashable {
        public let rawValue: Int
        public init(rawValue: Int) { self.rawValue = rawValue }
    }
}

extension ISO.`32000`.DigitalSignature.SignatureReference.URParams.FormRights {
    public static let add = ISO.`32000`.DigitalSignature.SignatureReference.URParams.FormRights(
        rawValue: 1 << 0
    )
    public static let delete = ISO.`32000`.DigitalSignature.SignatureReference.URParams.FormRights(
        rawValue: 1 << 1
    )
    public static let fillIn = ISO.`32000`.DigitalSignature.SignatureReference.URParams.FormRights(
        rawValue: 1 << 2
    )
    public static let `import` = ISO.`32000`.DigitalSignature.SignatureReference.URParams.FormRights(
        rawValue: 1 << 3
    )
    public static let export = ISO.`32000`.DigitalSignature.SignatureReference.URParams.FormRights(
        rawValue: 1 << 4
    )
    public static let submitStandalone = ISO.`32000`.DigitalSignature.SignatureReference.URParams
        .FormRights(rawValue: 1 << 5)
    public static let spawnTemplate = ISO.`32000`.DigitalSignature.SignatureReference.URParams
        .FormRights(rawValue: 1 << 6)

    public static let barcodePlaintext = ISO.`32000`.DigitalSignature.SignatureReference.URParams
        .FormRights(rawValue: 1 << 7)

    public static let online = ISO.`32000`.DigitalSignature.SignatureReference.URParams.FormRights(
        rawValue: 1 << 8
    )
}
