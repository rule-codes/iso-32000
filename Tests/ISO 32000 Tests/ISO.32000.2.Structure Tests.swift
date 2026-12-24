import Byte
import Cardinal
import Geometry
import ISO
import ISO_32000
import ISO_32000_14_Document_interchange
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import Ordinal
import Testing

@Suite
struct `ISO.32000.2.Structure Tests` {

    static func text(_ bytes: [Byte]) -> String {
        String(decoding: bytes.map(\.underlying), as: UTF8.self)
    }

    static func written<Value>(_ write: (Value, inout [Byte]) -> Void, _ value: Value) -> String {
        var bytes: [Byte] = []
        write(value, &bytes)
        return text(bytes)
    }

    @Test
    func `A table element writes its structure type`() {
        #expect(Self.written(ISO.`32000`.`2`.THead.serialize(_:into:), .init()).contains("/THead"))
        #expect(Self.written(ISO.`32000`.`2`.TBody.serialize(_:into:), .init()).contains("/TBody"))
        #expect(Self.written(ISO.`32000`.`2`.TFoot.serialize(_:into:), .init()).contains("/TFoot"))
        #expect(Self.written(ISO.`32000`.`2`.TR.serialize(_:into:), .init()).contains("/TR"))
        #expect(
            Self.written(ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.StandardStructureTypes.OtherStructureTypes.CaptionStructureType.Caption.serialize(_:into:), .init()).contains("/Caption")
        )
    }

    @Test
    func `A header cell writes its spans and the headers it names`() {
        let two = Cardinal(UInt(2))
        #expect(ISO.`32000`.`2`.TD.Row(span: two).span == 2)
        #expect(ISO.`32000`.`2`.TD.Col(span: two).span == 2)
        let cell = ISO.`32000`.`2`.TH(
            row: .init(span: two),
            col: .init(span: two),
            headers: ["h"]
        )
        #expect(cell.row.span == 2 && cell.col.span == 2)
        let written = Self.written(ISO.`32000`.`2`.TH.serialize(_:into:), cell)
        #expect(written.contains("/RowSpan 2") && written.contains("/ColSpan 2") && written.contains("(h)"))
    }

    @Test
    func `An indirect reference writes as its numbers and R`() {
        let reference = ISO.`32000`.`2`.COS.IndirectReference(objectNumber: Ordinal(UInt(7)), generation: Cardinal(UInt(1)))
        #expect(reference.description == "7 1 R")
        #expect(Self.written(ISO.`32000`.`2`.COS.IndirectReference.serialize(_:into:), reference) == "7 1 R")
    }

    @Test
    func `A stream says how long its data is`() {
        let stream = ISO.`32000`.`2`.COS.Stream(data: [Byte(bitPattern: 0x41)])
        #expect(stream.dictionary == [:])
        #expect(stream.description.hasSuffix("stream<1 bytes>"))
    }

    @Test
    func `A dictionary holds what it is given`() {
        let dictionary = ISO.`32000`.`2`.COS.Dictionary([.length: .integer(1)])
        #expect(dictionary == [.length: .integer(1)])
    }

    @Test
    func `A version heads its file`() {
        #expect(Self.text(ISO.`32000`.`2`.Version.default.headerBytes).hasPrefix("%PDF-"))
    }

    @Test
    func `A literal string escapes its parentheses`() throws {
        #expect(Self.text(try ISO.`32000`.`2`.COS.StringValue("a(b").asLiteralWinAnsi()) == "(a\\(b)")
        #expect(throws: ISO.`32000`.`2`.Unencodable.self) {
            try ISO.`32000`.`2`.COS.StringValue("\u{4E00}").asLiteralWinAnsi()
        }
        let bytes = "a)".utf8.map { Byte(bitPattern: $0) }
        #expect(Self.text(ISO.`32000`.`2`.Syntax.Objects.Table.EscapeSequencesInLiteralStrings.literalString(from: bytes)) == "(a\\))")
    }

    @Test
    func `A name escapes a byte that is not visible`() throws {
        let name = try ISO.`32000`.`2`.COS.Name("a(b")
        #expect(Self.written(ISO.`32000`.`2`.COS.Name.serialize(_:into:), name) == "/a#28b")
    }

    @Test
    func `Binary data holds the bytes of its literal`() {
        let data: ISO.`32000`.`2`.TermsAndDefinitions.`Binary data`<[Byte]> = [Byte(bitPattern: 1), Byte(bitPattern: 2)]
        #expect(data.source.count == 2)
    }

    @Test
    func `The origin of a rectangle is its lower left corner`() {
        let rect = ISO.`32000`.`2`.UserSpace.Rectangle(
            x: .quantized(1),
            y: .quantized(2),
            width: .quantized(3),
            height: .quantized(4)
        )
        #expect(rect.origin.x == .quantized(1) && rect.origin.y == .quantized(2))
    }
}
