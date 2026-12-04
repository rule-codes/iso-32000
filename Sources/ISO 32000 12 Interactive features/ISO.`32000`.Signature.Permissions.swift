import Byte
import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.Signature {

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

        @available(*, deprecated, message: "takes docMDP: Ordinal, ur3: Ordinal")
        @_disfavoredOverload
        public init(
            docMDP: (some BinaryInteger)? = Int?.none,
            ur3: (some BinaryInteger)? = Int?.none
        ) {
            self.docMDP = docMDP.map { Int(clamping: $0) }
            self.ur3 = ur3.map { Int(clamping: $0) }
        }
    }
}
