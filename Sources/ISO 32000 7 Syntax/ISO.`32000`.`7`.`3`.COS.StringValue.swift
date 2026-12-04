public import ASCII
public import Binary
import Formatter
import IEEE_754
import ISO_32000_Annex_D
public import ISO_32000_3_Terms_and_definitions
import Standard_Library_Extensions

extension ISO.`32000`.`7`.`3`.COS {

    public struct StringValue: Sendable, Hashable, Codable {

        public let value: String

        public init(_ value: String) {
            self.value = value
        }
    }
}

extension ISO.`32000`.`7`.`3`.COS.StringValue: CustomStringConvertible {
    public var description: String {
        "(\(value))"
    }
}

extension ISO.`32000`.`7`.`3`.COS.StringValue: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.value = value
    }
}

extension ISO.`32000`.`7`.`3`.COS.StringValue: Binary.Serializable {

    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ str: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(.ascii.leftParenthesis)
        // swift-linter:disable:next string utf8 scanning
        // REASON: The PDF encodings map Unicode scalars to bytes (ISO 32000 Annex D), so each scalar is encoded whole; the UTF-8 bytes are not what the encoding reads.
        let useDocEnc = str.value.unicodeScalars.allSatisfy {
            ISO.`32000`.PDFDocEncoding.canEncode($0)
        }
        if useDocEnc {
            // swift-linter:disable:next string utf8 scanning
            // REASON: The PDF encodings map Unicode scalars to bytes (ISO 32000 Annex D), so each scalar is encoded whole; the UTF-8 bytes are not what the encoding reads.
            for scalar in str.value.unicodeScalars {
                guard let byte = ISO.`32000`.PDFDocEncoding.encode(scalar) else { continue }
                if let escaped = ISO.`32000`.`7`.`3`.Table.`3`.escapeTable[byte] {
                    buffer.append(contentsOf: escaped)
                } else {
                    buffer.append(byte)
                }
            }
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
