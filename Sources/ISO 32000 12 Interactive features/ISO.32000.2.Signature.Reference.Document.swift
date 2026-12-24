import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Signature.Reference {

    public struct Document: Sendable, Hashable {

        public var permissions: Permission

        public var version: Version

        public init(
            permissions: Permission = .formFillingAndSigning,
            version: Version = .v1_2
        ) {
            self.permissions = permissions
            self.version = version
        }
    }
}
