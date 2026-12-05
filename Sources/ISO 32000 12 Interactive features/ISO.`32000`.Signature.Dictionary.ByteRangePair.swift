import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
public import Ordinal

extension ISO.`32000`.Signature.Dictionary {

    public struct ByteRangePair: Sendable, Hashable {
        public var offset: Int
        public var length: Int

        public init(offset: Ordinal, length: Cardinal) {
            self.offset = Int(bitPattern: offset)
            self.length = Int(clamping: length)
        }

        @available(*, deprecated, message: "takes offset: Ordinal, length: Cardinal")
        @_disfavoredOverload
        public init(offset: some BinaryInteger, length: some BinaryInteger) {
            self.offset = Int(clamping: offset)
            self.length = Int(clamping: length)
        }
    }
}
