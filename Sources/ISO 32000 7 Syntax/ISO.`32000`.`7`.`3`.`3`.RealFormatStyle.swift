import ASCII
import Binary
public import Formatter
import IEEE_754
import ISO_32000_Annex_D
public import ISO_32000_3_Terms_and_definitions
import Standard_Library_Extensions

extension ISO.`32000`.`7`.`3`.`3` {

    public struct RealFormatStyle: Formatter.`Protocol`, Sendable {
        public init() {}
    }
}

extension ISO.`32000`.`7`.`3`.`3`.RealFormatStyle {
    public typealias Input = Double
    public typealias Output = String
    public typealias Failure = Never

    public func format(_ value: Double) -> String {
        var bytes: [Byte] = []
        ISO.`32000`.`7`.`3`.`3`.PDFNumber.serializeReal(value, into: &bytes)
        return String(decoding: bytes, as: UTF8.self)
    }
}
