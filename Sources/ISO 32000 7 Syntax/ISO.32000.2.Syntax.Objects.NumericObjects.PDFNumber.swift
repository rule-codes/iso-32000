public import ASCII
public import Binary
import Formatter
import IEEE_754
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects {

    public struct PDFNumber: Sendable, Binary.Serializable {
        public let value: Double
    }
}

extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects.PDFNumber {
    public static func serialize<Buffer>(
        _ number: ISO.`32000`.`2`.Syntax.Objects.NumericObjects.PDFNumber,
        into buffer: inout Buffer
    ) where Buffer: RangeReplaceableCollection, Buffer.Element == Byte {
        serializeReal(number.value, into: &buffer)
    }

    private static let maxDecimalPlaces = 5

    private static let multiplier: Double = 100_000

    static func serializeReal<Buffer: RangeReplaceableCollection>(
        _ value: Double,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {

        guard IEEE.`754`.Classification.isFinite(value) else {
            buffer.append(.ascii.0)
            return
        }

        let magnitude = value.magnitude
        let isNegative = value.sign == .minus

        let intPart: UInt64 = magnitude >= 0x1p64 ? UInt64.max : UInt64(magnitude)

        var fracDigits: UInt64 = 0
        if magnitude < 0x1p53 {
            let fracPart = magnitude - Double(intPart)
            fracDigits = UInt64((fracPart * Self.multiplier).rounded())
        }

        var carriedIntPart = intPart
        if fracDigits >= UInt64(Self.multiplier) {
            fracDigits = 0
            if carriedIntPart < UInt64.max { carriedIntPart += 1 }
        }

        if isNegative && !(carriedIntPart == 0 && fracDigits == 0) {
            buffer.append(.ascii.hyphen)
        }
        ASCII.Decimal.serialize(carriedIntPart, into: &buffer)

        if fracDigits != 0 {
            buffer.append(.ascii.period)

            var fracValue = fracDigits
            let zero = ASCII.Code.`0`

            func digit(_ value: UInt64) -> ASCII.Code {

                guard let code = ASCII.Decimal.code(UInt8(value % 10)) else {
                    preconditionFailure("A remainder of ten has a decimal digit")
                }
                return code
            }

            var digits = InlineArray<5, ASCII.Code>(repeating: zero)
            digits[4] = digit(fracValue)
            fracValue /= 10
            digits[3] = digit(fracValue)
            fracValue /= 10
            digits[2] = digit(fracValue)
            fracValue /= 10
            digits[1] = digit(fracValue)
            fracValue /= 10
            digits[0] = digit(fracValue)

            var count = 5
            while count > 1 && digits[count - 1] == zero {
                count -= 1
            }

            for index in digits.indices where index < count {
                buffer.append(digits[index].byte)
            }
        }
    }
}

extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects.PDFNumber: Swift.Equatable {}
extension ISO.`32000`.`2`.Syntax.Objects.NumericObjects.PDFNumber: Swift.Hashable {}
