import Byte
import ISO_32000_7_Syntax
public import ISO_32000_Shared

extension ISO.`32000`.Signature.Dictionary {

    public struct Changes: Sendable, Hashable {
        public var pagesAltered: Int
        public var fieldsAltered: Int
        public var fieldsFilled: Int

        public init(pagesAltered: Int, fieldsAltered: Int, fieldsFilled: Int) {
            self.pagesAltered = pagesAltered
            self.fieldsAltered = fieldsAltered
            self.fieldsFilled = fieldsFilled
        }
    }
}
