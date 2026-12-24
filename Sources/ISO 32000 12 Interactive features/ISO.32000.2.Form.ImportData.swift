import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Form {

    public struct ImportData: Sendable, Hashable {

        public var file: ISO.`32000`.`2`.File.Specification

        public init(file: ISO.`32000`.`2`.File.Specification) {
            self.file = file
        }
    }
}
