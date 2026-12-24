import Binary
import Byte
public import Cardinal
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Standard_Library_Extensions

extension ISO.`32000`.`2`.TH {

    public struct Row: Sendable, Hashable {

        public var span: Int

        public init(span: Cardinal = 1) {
            self.span = Int(clamping: span)
        }
    }
}
