import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Signature.Reference.Rights {

    public struct AnnotRights: OptionSet, Sendable, Hashable {
        public let rawValue: Int
        public init(rawValue: Int) { self.rawValue = rawValue }
    }
}

extension ISO.`32000`.`2`.Signature.Reference.Rights.AnnotRights {
    public static let create = ISO.`32000`.`2`.Signature.Reference.Rights.AnnotRights(
        rawValue: 1 << 0
    )
    public static let delete = ISO.`32000`.`2`.Signature.Reference.Rights.AnnotRights(
        rawValue: 1 << 1
    )
    public static let modify = ISO.`32000`.`2`.Signature.Reference.Rights.AnnotRights(
        rawValue: 1 << 2
    )
    public static let copy = ISO.`32000`.`2`.Signature.Reference.Rights.AnnotRights(
        rawValue: 1 << 3
    )
    public static let `import` = ISO.`32000`.`2`.Signature.Reference.Rights.AnnotRights(
        rawValue: 1 << 4
    )
    public static let export = ISO.`32000`.`2`.Signature.Reference.Rights.AnnotRights(
        rawValue: 1 << 5
    )

    public static let online = ISO.`32000`.`2`.Signature.Reference.Rights.AnnotRights(
        rawValue: 1 << 6
    )

    public static let summaryView = ISO.`32000`.`2`.Signature.Reference.Rights
        .AnnotRights(rawValue: 1 << 7)
}
