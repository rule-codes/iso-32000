public import ASCII
import Binary
import Byte
import ISO_32000_7_Syntax
public import ISO_32000_Annex_D

extension ISO.`32000`.COS.StringValue {

    /// The string's Unicode scalars, the units the PDF encodings map to bytes.
    private var scalars: Swift.String.UnicodeScalarView {
        // swift-linter:disable:next string utf8 scanning
        // REASON: The PDF encodings map Unicode scalars to bytes (ISO 32000 Annex D), so each scalar is encoded whole; the UTF-8 bytes are not what the encoding reads.
        value.unicodeScalars
    }

    public var canUsePDFDocEncoding: Bool {
        scalars.allSatisfy { ISO.`32000`.PDFDocEncoding.canEncode($0) }
    }
}

extension ISO.`32000`.COS.StringValue {

    public func asLiteral() -> [Byte] {
        var result: [Byte] = [.ascii.leftParenthesis]

        if canUsePDFDocEncoding {

            for scalar in scalars {
                if let byte = ISO.`32000`.PDFDocEncoding.encode(scalar) {
                    if let escaped = ISO.`32000`.`7`.`3`.Table.`3`.escapeTable[byte] {
                        result.append(contentsOf: escaped)
                    } else {
                        result.append(byte)
                    }
                }
            }
        } else {

            result.append(Byte(bitPattern: 0xFE))
            result.append(Byte(bitPattern: 0xFF))
            for codeUnit in value.utf16 {

                for byte in codeUnit.bytes(endianness: .big) {

                    if let escaped = ISO.`32000`.`7`.`3`.Table.`3`.escapeTable[byte] {
                        result.append(contentsOf: escaped)
                    } else {
                        result.append(byte)
                    }
                }
            }
        }

        result.append(.ascii.rightParenthesis)
        return result
    }

    public func asLiteralWinAnsi() throws(ISO.`32000`.Unencodable) -> [Byte] {

        let encodedBytes = try [Byte](winAnsi: value, fallback: .enabled)

        return ISO.`32000`.`7`.`3`.Table.`3`.literalString(from: encodedBytes)
    }

    public func asHexadecimal() -> [Byte] {
        var result: [Byte] = [.ascii.lessThanSign]

        if canUsePDFDocEncoding {

            for scalar in scalars {
                if let byte = ISO.`32000`.PDFDocEncoding.encode(scalar) {

                    result.append(Self.hexChar(byte.underlying >> 4).byte)
                    result.append(Self.hexChar(byte.underlying & 0x0F).byte)
                }
            }
        } else {

            result.append(.ascii.F)
            result.append(.ascii.E)
            result.append(.ascii.F)
            result.append(.ascii.F)

            for codeUnit in value.utf16 {
                for byte in codeUnit.bytes(endianness: .big) {
                    result.append(Self.hexChar(byte.underlying >> 4).byte)
                    result.append(Self.hexChar(byte.underlying & 0x0F).byte)
                }
            }
        }

        result.append(.ascii.greaterThanSign)
        return result
    }

    private static func hexChar(_ nibble: UInt8) -> ASCII.Code {
        ASCII.Hexadecimal.code(nibble, case: .upper) ?? 0x30
    }

    public enum Format: Sendable {
        case literal
        case hexadecimal
    }

    public var preferredFormat: Format {

        guard canUsePDFDocEncoding else {
            return .hexadecimal
        }

        var escapeCount = 0
        for scalar in scalars {
            if let byte = ISO.`32000`.PDFDocEncoding.encode(scalar),
                ISO.`32000`.`7`.`3`.Table.`3`.escapeTable[byte] != nil
            {
                escapeCount += 1
            }
        }

        let total = scalars.count
        if total > 0 && Double(escapeCount) / Double(total) > 0.25 {
            return .hexadecimal
        }
        return .literal
    }
}

extension ISO.`32000`.COS.StringValue {

    public init<C: Swift::Collection>(pdfStringBytes bytes: C) where C.Element == Byte {
        switch ISO.`32000`.PDFDocEncoding.detectEncoding(bytes) {
        case .pdfDocEncoding:
            self.init(String(pdfDoc: [Byte](bytes), replacement: .enabled))

        case .utf16BE:

            let dataBytes = bytes.dropFirst(2)
            var codeUnits: [UInt16] = []
            codeUnits.reserveCapacity(dataBytes.count / 2)
            var iterator = dataBytes.makeIterator()
            while let hi = iterator.next(), let lo = iterator.next() {
                codeUnits.append(UInt16(hi.underlying) << 8 | UInt16(lo.underlying))
            }
            self.init(String(decoding: codeUnits, as: UTF16.self))

        case .utf8:

            let dataBytes = Array(bytes.dropFirst(3))
            self.init(String(decoding: dataBytes, as: UTF8.self))
        }
    }
}
