public import Byte
public import ISO_32000_7_Syntax
public import ISO_32000_Shared

extension ISO.`32000`.`12` {

    public enum `8` {}
}

extension ISO.`32000`.`12`.`8` {

    public typealias SignatureDictionary = ISO.`32000`.DigitalSignature.SignatureDictionary

    public typealias SignatureReference = ISO.`32000`.DigitalSignature.SignatureReference

    public typealias DSS = ISO.`32000`.DigitalSignature.DSS

    public typealias VRI = ISO.`32000`.DigitalSignature.VRI

    public typealias Permissions = ISO.`32000`.DigitalSignature.Permissions

    public typealias LegalAttestation = ISO.`32000`.DigitalSignature.LegalAttestation
}
