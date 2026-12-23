public import ASCII
public import Binary
import Byte
import Formatter
import IEEE_754
public import ISO
public import ISO_32000
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_Annex_D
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
            str.appendEscapedPDFDocLiteral(to: &buffer)
        } else {
            buffer.append(Byte(bitPattern: 0xFE))
            buffer.append(Byte(bitPattern: 0xFF))
            for codeUnit in str.value.utf16 {

                for byte in codeUnit.bytes(endianness: .big) {
                    appendEscaped(byte, to: &buffer)
                }
            }
        }
        buffer.append(.ascii.rightParenthesis)
    }
}

extension ISO.`32000`.COS.StringValue {

    public var canUsePDFDocEncoding: Bool {
        forEachPDFDocByte { _ in }.isEmpty
    }

    private func forEachPDFDocByte(_ body: (Byte) -> Void) -> [Unicode.Scalar] {
        [Byte].encodeEach(value, encoding: ISO.`32000`.PDFDocEncoding.self, withFallback: false, into: body)
    }

    package func appendEscapedPDFDocLiteral<Buffer: RangeReplaceableCollection>(
        to buffer: inout Buffer
    ) where Buffer.Element == Byte {
        _ = forEachPDFDocByte { Self.appendEscaped($0, to: &buffer) }
    }

    package static func appendEscaped<Buffer: RangeReplaceableCollection>(
        _ byte: Byte,
        to buffer: inout Buffer
    ) where Buffer.Element == Byte {
        if let escaped = ISO.`32000`.`7`.`3`.Table.`3`.escapeTable[byte] {
            buffer.append(contentsOf: escaped)
        } else {
            buffer.append(byte)
        }
    }
}

extension ISO.`32000`.COS.StringValue {

    public func asLiteral() -> [Byte] {
        var result: [Byte] = []
        let isPDFDoc = canUsePDFDocEncoding
        result.reserveCapacity(isPDFDoc ? 2 * value.utf8.count + 2 : 4 * value.utf16.count + 4)
        Self.serialize(self, into: &result)
        return result
    }

    public func asLiteralWinAnsi() throws(ISO.`32000`.Unencodable) -> [Byte] {
        var result: [Byte] = []
        result.reserveCapacity(4 * value.utf8.count + 2)
        result.append(.ascii.leftParenthesis)
        let unencodable = [Byte].encodeEach(value, encoding: ISO.`32000`.WinAnsiEncoding.self, withFallback: true) {
            Self.appendEscaped($0, to: &result)
        }
        guard unencodable.isEmpty else { throw ISO.`32000`.Unencodable(unencodable) }
        result.append(.ascii.rightParenthesis)
        return result
    }

    public func asHexadecimal() -> [Byte] {
        var result: [Byte] = []
        let isPDFDoc = canUsePDFDocEncoding
        result.reserveCapacity(isPDFDoc ? 2 * value.utf8.count + 2 : 4 * value.utf16.count + 6)
        result.append(.ascii.lessThanSign)

        func appendHexadecimal(_ byte: Byte) {
            result.append(Self.hexChar(byte.underlying >> 4).byte)
            result.append(Self.hexChar(byte.underlying & 0x0F).byte)
        }

        if isPDFDoc {
            _ = forEachPDFDocByte { appendHexadecimal($0) }
        } else {

            result.append(.ascii.F)
            result.append(.ascii.E)
            result.append(.ascii.F)
            result.append(.ascii.F)

            for codeUnit in value.utf16 {
                for byte in codeUnit.bytes(endianness: .big) {
                    appendHexadecimal(byte)
                }
            }
        }

        result.append(.ascii.greaterThanSign)
        return result
    }

    private static func hexChar(_ nibble: UInt8) -> ASCII.Code {
        guard let code = ASCII.Hexadecimal.code(nibble, case: .upper) else {
            preconditionFailure("A nibble has a hexadecimal digit")
        }
        return code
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
        var total = 0
        _ = forEachPDFDocByte { byte in
            total += 1
            if ISO.`32000`.`7`.`3`.Table.`3`.escapeTable[byte] != nil { escapeCount += 1 }
        }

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
