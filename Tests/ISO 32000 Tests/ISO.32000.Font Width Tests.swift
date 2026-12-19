import Byte
import Geometry
import ISO
import ISO_32000
import ISO_32000_9_Text
import ISO_32000_Annex_D
import Testing

extension `ISO.32000.Font Tests` {

    @Suite
    struct `Width Correctness` {

        struct Case: Sendable, CustomTestStringConvertible {
            let text: String
            let designUnits: Double

            // swift-linter:disable:next string utf8 scanning
            // REASON: WinAnsi encodes one Unicode scalar to one byte, so the test counts and encodes scalars, not UTF-8 bytes.
            var testDescription: String { "\(text.unicodeScalars.count) scalars" }
        }

        static let cases: [Case] = [
            Case(text: "", designUnits: 0),
            Case(text: "Hello Worl", designUnits: 4611),
            Case(text: "Hello World", designUnits: 5167),
            Case(text: String(repeating: "Lorem ipsum dolor sit amet. ", count: 4), designUnits: 50460),
            Case(text: String(repeating: "a", count: 100), designUnits: 55600),
            Case(text: String(repeating: "a", count: 1000), designUnits: 556000),
            Case(text: "a\u{2026}", designUnits: 1556),
        ]

        @Test(arguments: cases)
        func `Helvetica string width at 1000 pt equals the summed AFM widths`(_ c: Case) throws {
            #expect(try ISO.`32000`.Font.helvetica.width(of: c.text, atSize: 1000).underlying == c.designUnits)
        }

        @Test(arguments: cases)
        func `Helvetica WinAnsi byte width equals the string width of the same text`(_ c: Case) throws {
            // swift-linter:disable:next string utf8 scanning
            // REASON: WinAnsi encodes one Unicode scalar to one byte, so the test encodes scalars, not UTF-8 bytes.
            let scalars = c.text.unicodeScalars
            let bytes = scalars.compactMap(ISO.`32000`.WinAnsiEncoding.encode)
            #expect(bytes.count == scalars.count)
            #expect(ISO.`32000`.Font.helvetica.winAnsi.width(of: bytes, atSize: 1000).underlying == c.designUnits)
        }

        @Test
        func `WinAnsi byte 0x85 is the ellipsis at 1000 units`() throws {
            let bytes: [Byte] = [0x61, 0x85].map(Byte.init(bitPattern:))
            #expect(ISO.`32000`.Font.helvetica.winAnsi.width(of: bytes, atSize: 1000).underlying == 1556)
        }

        @Test
        func `an arrow and a check mark measure the fallback bytes showText draws`() throws {
            #expect(try ISO.`32000`.Font.helvetica.width(of: "\u{2192}", atSize: 1000).underlying == 917)
            #expect(try ISO.`32000`.Font.helvetica.width(of: "\u{2713}", atSize: 1000).underlying == 389)
            #expect(try ISO.`32000`.Font.helvetica.metrics.bullet.width.underlying == 350)

            let drawn = try [Byte](winAnsi: "a\u{2192}\u{2713}", fallback: .enabled)
            #expect(drawn == [0x61, 0x2D, 0x3E, 0x2A].map(Byte.init(bitPattern:)))
            #expect(
                try ISO.`32000`.Font.helvetica.winAnsi.width(of: drawn, atSize: 1000).underlying
                    == ISO.`32000`.Font.helvetica.width(of: "a\u{2192}\u{2713}", atSize: 1000).underlying
            )
        }

        @Test
        func `width at 12 pt is the AFM sum scaled and quantized to 0.01 user-space units`() throws {
            #expect(try ISO.`32000`.Font.helvetica.width(of: "Hello World", atSize: 12).underlying == 62.0)
            #expect(try ISO.`32000`.Font.helvetica.width(of: "a", atSize: 12).underlying == 6.67)
        }
    }
}
