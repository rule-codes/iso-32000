import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Signature.VRI {

    public enum PDFKey: String, CodingKey {
        case cert = "Cert"
        case crl = "CRL"
        case ocsp = "OCSP"
        case createdTime = "TU"
        case timestamp = "TS"
    }
}
