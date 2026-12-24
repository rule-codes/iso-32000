import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Signature.Reference {

    public struct Rights: Sendable, Hashable {

        public var document: DocumentRights

        public var message: String?

        public var version: Version

        public var annots: AnnotRights

        public var form: FormRights

        public var signature: SignatureRights

        public var embeddedFiles: EmbeddedFileRights

        public var enforceRestrictions: Bool

        public init(
            document: DocumentRights = [],
            message: String? = nil,
            version: Version = .v2_2,
            annots: AnnotRights = [],
            form: FormRights = [],
            signature: SignatureRights = [],
            embeddedFiles: EmbeddedFileRights = [],
            enforceRestrictions: Bool = false
        ) {
            self.document = document
            self.message = message
            self.version = version
            self.annots = annots
            self.form = form
            self.signature = signature
            self.embeddedFiles = embeddedFiles
            self.enforceRestrictions = enforceRestrictions
        }
    }
}
