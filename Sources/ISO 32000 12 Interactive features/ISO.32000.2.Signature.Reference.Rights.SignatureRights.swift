import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Signature.Reference.Rights {

    public struct SignatureRights: OptionSet, Sendable, Hashable {
        public let rawValue: Int
        public init(rawValue: Int) { self.rawValue = rawValue }
    }
}

extension ISO.`32000`.`2`.Signature.Reference.Rights.SignatureRights {

    public static let modify = ISO.`32000`.`2`.Signature.Reference.Rights
        .SignatureRights(rawValue: 1 << 0)
}
