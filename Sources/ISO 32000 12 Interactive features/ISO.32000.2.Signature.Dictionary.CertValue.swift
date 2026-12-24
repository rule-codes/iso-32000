public import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Signature.Dictionary {

    public enum CertValue: Sendable, Hashable {

        case single([Byte])

        case chain([[Byte]])
    }
}
