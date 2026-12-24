import Byte
import ISO
import ISO_32000
import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
import Testing

private struct Kept:
    ISO.`32000`.`2`.WinAnsiEncoding.Code.Serializable,
    ISO.`32000`.`2`.PDFDocEncoding.Code.Serializable,
    ISO.`32000`.`2`.StandardEncoding.Code.Serializable,
    ISO.`32000`.`2`.MacRomanEncoding.Code.Serializable,
    ISO.`32000`.`2`.SymbolEncoding.Code.Serializable,
    ISO.`32000`.`2`.ZapfDingbatsEncoding.Code.Serializable
{
    typealias Error = Never

    let bytes: [Byte]

    init<Bytes: Swift::Collection>(winAnsi bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.bytes = Array(bytes)
    }

    init<Bytes: Swift::Collection>(pdfDoc bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.bytes = Array(bytes)
    }

    init<Bytes: Swift::Collection>(standard bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.bytes = Array(bytes)
    }

    init<Bytes: Swift::Collection>(macRoman bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.bytes = Array(bytes)
    }

    init<Bytes: Swift::Collection>(symbol bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.bytes = Array(bytes)
    }

    init<Bytes: Swift::Collection>(zapfDingbats bytes: Bytes, in context: Void) where Bytes.Element == Byte {
        self.bytes = Array(bytes)
    }

    static func serialize<Buffer: RangeReplaceableCollection>(winAnsi value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.bytes) }

    static func serialize<Buffer: RangeReplaceableCollection>(pdfDoc value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.bytes) }

    static func serialize<Buffer: RangeReplaceableCollection>(standard value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.bytes) }

    static func serialize<Buffer: RangeReplaceableCollection>(macRoman value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.bytes) }

    static func serialize<Buffer: RangeReplaceableCollection>(symbol value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.bytes) }

    static func serialize<Buffer: RangeReplaceableCollection>(zapfDingbats value: Self, into buffer: inout Buffer)
    where Buffer.Element == Byte { buffer.append(contentsOf: value.bytes) }
}

private func byte(_ value: UInt8) -> Byte { Byte(bitPattern: value) }

private func undefined(_ decode: (Byte) -> Unicode.Scalar?) -> Byte {
    (UInt8.min...UInt8.max).map { byte($0) }.first { decode($0) == nil } ?? byte(0)
}

@Suite
struct `ISO.32000.2.Encoding Conveniences Tests` {

    @Test
    func `A WinAnsi byte, its text and its wrapper agree`() {
        let a = byte(0x41)
        #expect(a.winAnsi.decoded == "A")
        #expect(a.winAnsi.isDefined)
        #expect([Byte](winAnsi: "A") == [a])
        #expect([Byte](winAnsi: "\u{4E00}") == nil)
        #expect(String(winAnsi: [a]) == "A")
        let gap = undefined(ISO.`32000`.`2`.WinAnsiEncoding.decode)
        #expect(String(winAnsi: [a, gap], replacement: .enabled) == "A\u{FFFD}")
        #expect([a].winAnsi.isValid)
        #expect(![gap].winAnsi.isValid)
        #expect(Kept(winAnsi: [a]).bytes == [a])
    }

    @Test
    func `A throwing encoder keeps controls on request and throws on a character it lacks`() throws {
        #expect(try [Byte](winAnsi: "A\n", controls: .preserved) == [byte(0x41), byte(0x0A)])
        #expect(throws: ISO.`32000`.`2`.Unencodable.self) {
            try [Byte](winAnsi: "\u{4E00}", controls: .encoded)
        }
        #expect(try [Byte]("A", encoding: ISO.`32000`.`2`.WinAnsiEncoding.self, controls: .encoded) == [byte(0x41)])
    }

    @Test
    func `A PDFDoc byte, its text and its wrapper agree`() {
        let a = byte(0x41)
        #expect(a.pdfDoc.decoded == "A")
        #expect(a.pdfDoc.isDefined)
        #expect([Byte](pdfDoc: "A") == [a])
        #expect(String(pdfDoc: [a]) == "A")
        let gap = undefined(ISO.`32000`.`2`.PDFDocEncoding.decode)
        #expect(String(pdfDoc: [a, gap], replacement: .enabled) == "A\u{FFFD}")
        #expect([a].pdfDoc.isValid)
        #expect(![gap].pdfDoc.isValid)
        #expect(Kept(pdfDoc: [a]).bytes == [a])
    }

    @Test
    func `A Standard byte, its text and its wrapper agree`() {
        let a = byte(0x41)
        #expect(a.standard.decoded == "A")
        #expect(a.standard.isDefined)
        #expect([Byte](standard: "A") == [a])
        #expect(String(standard: [a]) == "A")
        let gap = undefined(ISO.`32000`.`2`.StandardEncoding.decode)
        #expect(String(standard: [a, gap], replacement: .enabled) == "A\u{FFFD}")
        #expect([a].standard.isValid)
        #expect(![gap].standard.isValid)
        #expect(Kept(standard: [a]).bytes == [a])
    }

    @Test
    func `A MacRoman byte, its text and its wrapper agree`() {
        let a = byte(0x41)
        #expect(a.macRoman.decoded == "A")
        #expect(a.macRoman.isDefined)
        #expect([Byte](macRoman: "A") == [a])
        #expect(String(macRoman: [a]) == "A")
        let gap = undefined(ISO.`32000`.`2`.MacRomanEncoding.decode)
        #expect(String(macRoman: [a, gap], replacement: .enabled) == "A\u{FFFD}")
        #expect([a].macRoman.isValid)
        #expect(![gap].macRoman.isValid)
        #expect(Kept(macRoman: [a]).bytes == [a])
    }

    @Test
    func `A Symbol byte is a Greek letter where Latin has A`() {
        let alpha = byte(0x41)
        #expect(alpha.symbol.decoded == "\u{0391}")
        #expect(alpha.symbol.isDefined)
        #expect([Byte](symbol: "\u{0391}") == [alpha])
        #expect(String(symbol: [alpha]) == "\u{0391}")
        let gap = undefined(ISO.`32000`.`2`.SymbolEncoding.decode)
        #expect(String(symbol: [alpha, gap], replacement: .enabled) == "\u{0391}\u{FFFD}")
        #expect([alpha].symbol.isValid)
        #expect(![gap].symbol.isValid)
        #expect(Kept(symbol: [alpha]).bytes == [alpha])
    }

    @Test
    func `A ZapfDingbats byte is a dingbat`() {
        let scissors = byte(0x21)
        #expect(scissors.zapfDingbats.decoded == "\u{2701}")
        #expect(scissors.zapfDingbats.isDefined)
        #expect([Byte](zapfDingbats: "\u{2701}") == [scissors])
        #expect(String(zapfDingbats: [scissors]) == "\u{2701}")
        let gap = undefined(ISO.`32000`.`2`.ZapfDingbatsEncoding.decode)
        #expect(String(zapfDingbats: [scissors, gap], replacement: .enabled) == "\u{2701}\u{FFFD}")
        #expect([scissors].zapfDingbats.isValid)
        #expect(![gap].zapfDingbats.isValid)
        #expect(Kept(zapfDingbats: [scissors]).bytes == [scissors])
    }

    @Test
    func `A MacExpert wrapper refuses a byte the encoding leaves empty`() {
        #expect([byte(0x20)].macExpert.isValid)
        #expect(![undefined(ISO.`32000`.`2`.MacExpertEncoding.decode)].macExpert.isValid)
    }

    @Test
    func `A glyph name reads as its text`() {
        let name = ISO.`32000`.`2`.GlyphName(bytes: [byte(0x41), byte(0x65)])
        #expect(String(name) == "Ae")
        #expect(name.description == "Ae")
        #expect(ISO.`32000`.`2`.GlyphName("Ae") == name)
    }
}
