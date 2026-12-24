import ASCII
import Binary
public import Formatter
import IEEE_754
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects {

    public struct RealFormatStyle: Formatter.`Protocol`, Sendable {
        public init() {}
    }
}

extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle {
    public typealias Input = Double
    public typealias Output = String
    public typealias Failure = Never

    public func format(_ value: Double) -> String {
        var bytes: [Byte] = []
        bytes.reserveCapacity(32)
        ISO.`32000`.`2`.Syntax.Objects.NumericObjects.PDFNumber.serializeReal(value, into: &bytes)
        return String(unsafeUninitializedCapacity: bytes.count) { text in
            for (offset, byte) in bytes.enumerated() {
                unsafe text[offset] = byte.underlying
            }
            return bytes.count
        }
    }
}

extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle: Swift.Equatable {}
extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle: Swift.Hashable {}
