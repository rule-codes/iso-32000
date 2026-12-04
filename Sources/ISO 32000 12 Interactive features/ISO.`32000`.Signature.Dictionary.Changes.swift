import Byte
public import Cardinal
import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Signature.Dictionary {

    public struct Changes: Sendable, Hashable {
        public var pagesAltered: Int
        public var fieldsAltered: Int
        public var fieldsFilled: Int

        public init(pagesAltered: Cardinal, fieldsAltered: Cardinal, fieldsFilled: Cardinal) {
            self.pagesAltered = Int(clamping: pagesAltered)
            self.fieldsAltered = Int(clamping: fieldsAltered)
            self.fieldsFilled = Int(clamping: fieldsFilled)
        }

        @available(*, deprecated, message: "takes pagesAltered: Cardinal, fieldsAltered: Cardinal, fieldsFilled: Cardinal")
        @_disfavoredOverload
        public init(pagesAltered: some BinaryInteger, fieldsAltered: some BinaryInteger, fieldsFilled: some BinaryInteger) {
            self.pagesAltered = Int(clamping: pagesAltered)
            self.fieldsAltered = Int(clamping: fieldsAltered)
            self.fieldsFilled = Int(clamping: fieldsFilled)
        }
    }
}
