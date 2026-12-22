import Byte
import Cardinal
import Geometry
import ISO
import ISO_32000
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_9_Text
import Testing

@Suite
struct `ISO.32000.Text Metrics Tests` {

    typealias Matrix = ISO.`32000`.Text.Matrix
    typealias Metrics = ISO.`32000`.Font.Metrics
    typealias Font = ISO.`32000`.Font

    static let ten = ISO.`32000`.UserSpace.Size<1>(.init(10))

    static let metrics = Metrics(
        widths: [65: 700],
        defaultWidth: 500,
        ascender: 800,
        descender: -200,
        capHeight: 700,
        xHeight: 400,
        leading: 100
    )

    @Test
    func `Text matrices concatenate as the rows of table 106`() {
        #expect(Matrix(e: 2, f: 3) == Matrix.translation(tx: 2, ty: 3))
        #expect(Matrix.scaling(sx: 2, sy: 3) == Matrix(a: 2, d: 3))
        let moved = Matrix.concatenating(.translation(tx: 1, ty: 1), .scaling(sx: 2, sy: 3))
        #expect(moved == Matrix(a: 2, d: 3, e: 2, f: 3))
        #expect(Matrix.td(tx: 4, ty: 5, lineMatrix: .identity) == .translation(tx: 4, ty: 5))
        let rendered = Matrix.rendering(
            textMatrix: .identity,
            fontSize: 10,
            horizontalScaling: 50,
            rise: 2,
            ctm: .identity
        )
        #expect(rendered == Matrix(a: 5, d: 10, f: 2))
    }

    @Test
    func `A rendering mode fills, strokes and clips as table 104 says`() {
        let modes = ISO.`32000`.Text.Rendering.Mode.allCases
        #expect(modes.filter(\.fills).map(\.rawValue) == [0, 2, 4, 6])
        #expect(modes.filter(\.strokes).map(\.rawValue) == [1, 2, 5, 6])
        #expect(modes.filter(\.clips).map(\.rawValue) == [4, 5, 6, 7])
        #expect(modes.filter { !$0.isVisible }.map(\.rawValue) == [3, 7])
    }

    @Test
    func `A displacement follows the formulas of 9.4.4`() {
        let horizontal = ISO.`32000`.`9`.`4`.Displacement.horizontal(
            glyphWidth: 0.5,
            adjustment: 100,
            fontSize: 10,
            characterSpacing: 1,
            wordSpacing: 2,
            horizontalScaling: 50,
            spacing: .applied
        )
        #expect(abs(horizontal - 3.5) < 1e-9)
        let vertical = ISO.`32000`.`9`.`4`.Displacement.vertical(
            glyphHeight: 0.5,
            fontSize: 10,
            characterSpacing: 1,
            wordSpacing: 2,
            spacing: .applied
        )
        #expect(abs(vertical - 8) < 1e-9)
    }

    @Test
    func `A text made from bytes keeps them and reads back`() {
        let text = ISO.`32000`.Text(bytes: [Byte(bitPattern: 0x41)])
        #expect(text.content == [Byte(bitPattern: 0x41)])
        #expect(text.unencodable.isEmpty)
        #expect(text.string == "A")
    }

    @Test
    func `A width and a height scale by the size over the units of an em`() {
        #expect(ISO.`32000`.FontDesign.Width(500).scaled(by: Self.ten) == .quantized(5))
        #expect(ISO.`32000`.FontDesign.Height(800).scaled(by: Self.ten) == .quantized(8))
    }

    @Test
    func `A metric gives the width of a byte, a run and a text`() throws {
        let a = Byte(bitPattern: 0x41)
        let b = Byte(bitPattern: 0x42)
        let metrics = Self.metrics
        #expect(metrics.width(of: UInt32(65)).underlying == 700)
        #expect(metrics.width(of: UInt32(66)).underlying == 500)
        #expect(metrics.missingWidth == 500)
        #expect(metrics.width(of: a).underlying == 700)
        #expect(metrics.width(of: [a, b]).underlying == 1200)
        #expect(metrics.width(of: [a, b], atSize: Self.ten) == .quantized(12))
        #expect(try metrics.width(of: "AB").underlying == 1200)
        #expect(try metrics.width(of: "AB", atSize: Self.ten) == .quantized(12))
        #expect(throws: ISO.`32000`.Unencodable.self) { try metrics.width(of: "\u{4E00}") }
        #expect(metrics.winAnsi.width(of: a).underlying == 700)
        #expect(metrics.winAnsi.width(of: [a]).underlying == 700)
        #expect(metrics.winAnsi.width(of: [a], atSize: Self.ten) == .quantized(7))
        #expect(try metrics.bullet.width.underlying == 500)
        #expect(try metrics.bullet.width(atSize: Self.ten) == .quantized(5))
    }

    @Test
    func `A metric gives its heights at a size and as multiples of the size`() {
        let metrics = Self.metrics
        #expect(metrics.lineHeight.underlying == 1000)
        #expect(metrics.normalLineHeight.underlying == 1100)
        #expect(metrics.lineHeight(atSize: Self.ten) == .quantized(10))
        #expect(metrics.normalLineHeight(atSize: Self.ten) == .quantized(11))
        #expect(metrics.ascender(atSize: Self.ten) == .quantized(8))
        #expect(metrics.descender(atSize: Self.ten) == .quantized(-2))
        #expect(metrics.xHeight(atSize: Self.ten) == .quantized(4))
        #expect(metrics.capHeight(atSize: Self.ten) == .quantized(7))
        #expect(metrics.line.height.value == 1)
        #expect(metrics.line.normal.value == 1.1)
        #expect(Metrics.Line.Multiplier(1.5).value == 1.5)
    }

    @Test
    func `The standard fonts are found by family, weight and style`() {
        #expect(Font.symbol.baseFontName != Font.zapfDingbats.baseFontName)
        #expect(Font.courier.isMonospaced && !Font.helvetica.isMonospaced)
        #expect(Font.helvetica.bold.weight == .bold)
        #expect(Font.times.italic.style == .italic)
        #expect(Font.helvetica.italic.style == .oblique)
        #expect(Font.helvetica.bold.regular == .helvetica)
        #expect(Font.helvetica.bold.bold == Font.helvetica.bold)
        #expect(Font.times.italic.italic == Font.times.italic)
        #expect(Font.symbol.bold == .symbol)
        #expect(Font.symbol.italic == .symbol)
        #expect(Font.symbol.regular == .symbol)
    }

    @Test
    func `A font stated by its parts keeps them`() throws {
        let font = Font(
            baseFontName: try ISO.`32000`.COS.Name("Mine"),
            resourceName: try ISO.`32000`.COS.Name("F99"),
            metrics: Self.metrics,
            pitch: .fixed,
            weight: .regular,
            style: .normal,
            family: .custom
        )
        #expect(font.isMonospaced)
        #expect(!font.isEmbedded)
        #expect(font.family == .custom)
        #expect(try font.width(of: "A", atSize: Self.ten) == .quantized(7))
        #expect(ISO.`32000`.Text.Font.Reference(name: "Mine").name == "Mine")
    }
}
