public import ASCII
public import Binary
import Formatter
import IEEE_754
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
import Standard_Library_Extensions

extension ISO.`32000`.COS {

    public struct StringValue: Sendable, Hashable, Codable {

        public let value: String

        public init(_ value: String) {
            self.value = value
        }
    }
}

extension ISO.`32000`.COS.StringValue: CustomStringConvertible {
    public var description: String {
        "(\(value))"
    }
}

extension ISO.`32000`.COS.StringValue: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.value = value
    }
}

extension ISO.`32000`.COS.StringValue: Binary.Serializable {

    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ str: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(.ascii.leftParenthesis)
        if str.canUsePDFDocEncoding {
            buffer.append(contentsOf: str.escapedPDFDocLiteral)
        } else {
            buffer.append(Byte(bitPattern: 0xFE))
            buffer.append(Byte(bitPattern: 0xFF))
            for codeUnit in str.value.utf16 {

                for byte in codeUnit.bytes(endianness: .big) {
                    if let escaped = ISO.`32000`.`7`.`3`.Table.`3`.escapeTable[byte] {
                        buffer.append(contentsOf: escaped)
                    } else {
                        buffer.append(byte)
                    }
                }
            }
        }
        buffer.append(.ascii.rightParenthesis)
    }
}
