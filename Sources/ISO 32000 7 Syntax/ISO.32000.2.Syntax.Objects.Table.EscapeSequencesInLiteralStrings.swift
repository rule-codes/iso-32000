public import ASCII
import Binary
import Formatter
import IEEE_754
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Syntax.Objects.Table {

    public enum EscapeSequencesInLiteralStrings {}

    public typealias `3` = EscapeSequencesInLiteralStrings
}

extension ISO.`32000`.`2`.Syntax.Objects.Table.EscapeSequencesInLiteralStrings {

    public static let escapeTable: [Byte: [Byte]] = [
        .ascii.lf: [.ascii.backslash, .ascii.n],
        .ascii.cr: [.ascii.backslash, .ascii.r],
        .ascii.htab: [.ascii.backslash, .ascii.t],
        .ascii.bs: [.ascii.backslash, .ascii.b],
        .ascii.ff: [.ascii.backslash, .ascii.f],
        .ascii.leftParenthesis: [.ascii.backslash, .ascii.leftParenthesis],
        .ascii.rightParenthesis: [.ascii.backslash, .ascii.rightParenthesis],
        .ascii.backslash: [.ascii.backslash, .ascii.backslash],
    ]

    @usableFromInline
    internal static let escapeCharLookup: InlineArray<256, Byte> = {
        var table = InlineArray<256, Byte>(repeating: Byte(bitPattern: 0))
        table[Int(UInt8.ascii.lf)] = .ascii.n
        table[Int(UInt8.ascii.cr)] = .ascii.r
        table[Int(UInt8.ascii.htab)] = .ascii.t
        table[Int(UInt8.ascii.bs)] = .ascii.b
        table[Int(UInt8.ascii.ff)] = .ascii.f
        table[Int(UInt8.ascii.leftParenthesis)] = .ascii.leftParenthesis
        table[Int(UInt8.ascii.rightParenthesis)] = .ascii.rightParenthesis
        table[Int(UInt8.ascii.backslash)] = .ascii.backslash
        return table
    }()

    @inlinable
    public static func serializeLiteralString<
        Bytes: Swift::Collection,
        Buffer: RangeReplaceableCollection
    >(
        _ bytes: Bytes,
        into buffer: inout Buffer
    ) where Bytes.Element == Byte, Buffer.Element == Byte {
        buffer.append(.ascii.leftParenthesis)
        for byte in bytes {
            let escapeChar = escapeCharLookup[Int(byte.underlying)]
            if escapeChar != Byte(bitPattern: 0) {
                buffer.append(.ascii.backslash)
                buffer.append(escapeChar)
            } else {
                buffer.append(byte)
            }
        }
        buffer.append(.ascii.rightParenthesis)
    }

    @inlinable
    public static func literalString<Bytes: Swift::Collection>(
        from bytes: Bytes
    ) -> [Byte] where Bytes.Element == Byte {
        var result: [Byte] = []
        result.reserveCapacity(bytes.count + 2)
        serializeLiteralString(bytes, into: &result)
        return result
    }
}
