import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
public import Ordinal

extension ISO.`32000`.`2`.Signature {

    public struct Permissions: Sendable, Hashable {

        public var docMDP: Int?

        public var ur3: Int?

        public init(
            docMDP: Ordinal? = nil,
            ur3: Ordinal? = nil
        ) {
            self.docMDP = docMDP.map { Int(bitPattern: $0) }
            self.ur3 = ur3.map { Int(bitPattern: $0) }
        }
    }
}
