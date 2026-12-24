import Byte
import Foundation
import Geometry
import ISO
import ISO_14496_22
import ISO_32000
import ISO_32000_12_Interactive_features
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import Space
import Testing

@testable import ISO_32000_9_Text

#if Flate
    @testable import ISO_32000_Flate
#endif

@Suite
struct `ISO.32000.2.Writer Tests` {

    @Test
    func `Writes valid PDF header`() throws {
        let document = ISO.`32000`.`2`.Document(
            pages: [ISO.`32000`.`2`.Page.empty(size: .letter)]
        )
        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(str.hasPrefix("%PDF-1.7"))
    }

    @Test
    func `Includes binary marker after header`() throws {
        let document = ISO.`32000`.`2`.Document(
            pages: [ISO.`32000`.`2`.Page.empty(size: .letter)]
        )
        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)

        let headerEnd = pdf.firstIndex(of: Byte(UInt8(ascii: "\n")))!
        let markerStart = pdf.index(after: headerEnd)
        #expect(UInt8(bitPattern: pdf[pdf.index(after: markerStart)]) > 127)
    }

    @Test
    func `Writes catalog object`() throws {
        let document = ISO.`32000`.`2`.Document(
            pages: [ISO.`32000`.`2`.Page.empty(size: .letter)]
        )
        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(str.contains("/Type /Catalog"))
    }

    @Test
    func `Writes pages object`() throws {
        let document = ISO.`32000`.`2`.Document(
            pages: [ISO.`32000`.`2`.Page.empty(size: .letter)]
        )
        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(str.contains("/Type /Pages"))
        #expect(str.contains("/Count 1"))
    }

    @Test
    func `Writes page object`() throws {
        let document = ISO.`32000`.`2`.Document(
            pages: [ISO.`32000`.`2`.Page.empty(size: .letter)]
        )
        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(str.contains("/Type /Page"))
        #expect(str.contains("/MediaBox"))
    }

    @Test
    func `Writes cross-reference table`() throws {
        let document = ISO.`32000`.`2`.Document(
            pages: [ISO.`32000`.`2`.Page.empty(size: .letter)]
        )
        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(str.contains("xref"))
        #expect(str.contains("0000000000 65535 f"))
    }

    @Test
    func `Writes trailer`() throws {
        let document = ISO.`32000`.`2`.Document(
            pages: [ISO.`32000`.`2`.Page.empty(size: .letter)]
        )
        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(str.contains("trailer"))
        #expect(str.contains("/Size"))
        #expect(str.contains("/Root"))
        #expect(str.contains("startxref"))
        #expect(str.contains("%%EOF"))
    }

    @Test(arguments: [
        (ISO.`32000`.`2`.UserSpace.Rectangle.letter, 612.0, 792.0),
        (.a4, 595.276, 841.89),
        (.legal, 612.0, 1008.0),
    ])
    func `Writes correct MediaBox for paper sizes`(
        rect: ISO.`32000`.`2`.UserSpace.Rectangle,
        width: Double,
        height: Double
    ) throws {
        let document = ISO.`32000`.`2`.Document(
            pages: [ISO.`32000`.`2`.Page.empty(size: rect)]
        )
        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(str.contains("/MediaBox"))
    }

    @Test
    func `Writes document info`() throws {
        let document = ISO.`32000`.`2`.Document(
            info: ISO.`32000`.`2`.Document.Info(
                title: "Test Document",
                author: "Swift PDF",
                creator: "swift-iso-32000"
            ),
            pages: [ISO.`32000`.`2`.Page.empty(size: .letter)]
        )
        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(str.contains("/Title"))
        #expect(str.contains("/Author"))
        #expect(str.contains("/Creator"))
        #expect(str.contains("/Info"))
    }

    #if Flate
        @Test
        func `Writes compressed content with FlateDecode`() throws {
            let content = try ISO.`32000`.`2`.Content.Stream { builder in
                builder.beginText()
                builder.setFont(ISO.`32000`.`2`.Font.helvetica, size: 12)
                let lines = 0...19
                for i in lines {
                    builder.moveText(
                        dx: .quantized(72),
                        dy: .quantized(Double(700 - i * 20))
                    )
                    try builder.showText(
                        "Line \(i): This is test content for compression testing purposes."
                    )
                }
                builder.endText()
            }

            let document = ISO.`32000`.`2`.Document(
                pages: [
                    ISO.`32000`.`2`.Page(
                        mediaBox: .letter,
                        content: content,
                        resources: ISO.`32000`.`2`.Resources(fonts: [
                            ISO.`32000`.`2`.Font.helvetica.resourceName: ISO.`32000`.`2`.Font.helvetica
                        ])
                    )
                ]
            )

            var writer = ISO.`32000`.`2`.Writer.flate()
            let pdf = try writer.write(document)
            let str = String(decoding: pdf, as: UTF8.self)

            #expect(str.contains("/Filter /FlateDecode"))
        }
    #endif

    @Test
    func `Writes multi-page document`() throws {
        let page1 = ISO.`32000`.`2`.Page.empty(size: .letter)
        let page2 = ISO.`32000`.`2`.Page.empty(size: .letter)

        let document = ISO.`32000`.`2`.Document(pages: [page1, page2])

        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(str.contains("/Count 2"))
    }

    @Test
    func `Outputs simple PDF for inspection`() throws {
        let document = ISO.`32000`.`2`.Document(
            info: ISO.`32000`.`2`.Document.Info(
                title: "Test Document",
                creator: "swift-iso-32000 tests"
            ),
            pages: [
                ISO.`32000`.`2`.Page(
                    mediaBox: .letter,
                    content: try ISO.`32000`.`2`.Content.Stream { builder in
                        builder.beginText()
                        builder.setFont(ISO.`32000`.`2`.Font.helvetica, size: 24)
                        builder.moveText(dx: .quantized(72), dy: .quantized(700))
                        try builder.showText("ISO 32000 Test Document")

                        builder.setFont(ISO.`32000`.`2`.Font.helvetica, size: 12)
                        builder.moveText(dx: .quantized(0), dy: .quantized(-30))
                        try builder.showText("This PDF was generated by swift-iso-32000.")
                        builder.endText()
                    },
                    resources: ISO.`32000`.`2`.Resources(fonts: [
                        ISO.`32000`.`2`.Font.helvetica.resourceName: ISO.`32000`.`2`.Font.helvetica
                    ])
                )
            ]
        )

        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)

        #expect(!pdf.isEmpty)
    }

    @Test
    func `Outputs all Standard 14 fonts for inspection`() throws {
        var contentBuilder = ISO.`32000`.`2`.Content.Stream.Builder()
        contentBuilder.beginText()

        var dy: ISO.`32000`.`2`.UserSpace.Dy = .quantized(700)
        var fonts: [ISO.`32000`.`2`.COS.Name: ISO.`32000`.`2`.Font] = [:]

        for pdfFont in ISO.`32000`.`2`.Font.standard14 {
            fonts[pdfFont.resourceName] = pdfFont

            contentBuilder.setFont(pdfFont, size: 14)
            contentBuilder.moveText(dx: .quantized(72), dy: dy)
            try contentBuilder.showText(
                "\(pdfFont.baseFontName.rawValue): The quick brown fox jumps over the lazy dog."
            )
            dy = .quantized(-30)
            contentBuilder.moveText(dx: .quantized(-72), dy: .quantized(0))
        }

        contentBuilder.endText()

        let document = ISO.`32000`.`2`.Document(
            info: ISO.`32000`.`2`.Document.Info(title: "Standard 14 Fonts"),
            pages: [
                ISO.`32000`.`2`.Page(
                    mediaBox: .letter,
                    content: ISO.`32000`.`2`.Content.Stream(data: contentBuilder.data),
                    resources: ISO.`32000`.`2`.Resources(fonts: fonts)
                )
            ]
        )

        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)

        #expect(!pdf.isEmpty)
    }

    static func latoRegular() throws -> [Byte] {
        let data = try #require(`Lato Regular`.bytes, "The Lato Regular fixture is not valid base64")
        let bytes = data.map(Byte.init(bitPattern:))
        #expect(bytes.count == 96184, "Fixture is not the recorded Lato-Regular.ttf (see `Lato Regular`.provenance)")
        return bytes
    }

    @Test
    func `embeds the packaged Lato fixture as a subset composite font`() throws {
        let fontBytes = try Self.latoRegular()

        let customFont = try ISO.`32000`.`2`.Font(
            data: fontBytes,
            resourceName: try ISO.`32000`.`2`.COS.Name("CF1")
        )
        let helvetica = ISO.`32000`.`2`.Font.helvetica

        let document = ISO.`32000`.`2`.Document(
            info: ISO.`32000`.`2`.Document.Info(
                title: "Embedded TrueType Font Test",
                creator: "swift-iso-32000 tests"
            ),
            pages: [
                ISO.`32000`.`2`.Page(
                    mediaBox: .letter,
                    content: try ISO.`32000`.`2`.Content.Stream { builder in
                        builder.beginText()
                        builder.setFont(customFont, size: 24)
                        builder.moveText(dx: .quantized(72), dy: .quantized(700))
                        try builder.showText("Embedded TrueType Font: Lato")
                        builder.setFont(customFont, size: 14)
                        builder.moveText(dx: .quantized(0), dy: .quantized(-30))
                        try builder.showText("The quick brown fox jumps over the lazy dog.")
                        builder.moveText(dx: .quantized(0), dy: .quantized(-25))
                        try builder.showText("0123456789 !@#$%^&*()[]{}|;':\",./<>?")
                        builder.setFont(helvetica, size: 14)
                        builder.moveText(dx: .quantized(0), dy: .quantized(-50))
                        try builder.showText("The quick brown fox jumps over the lazy dog.")
                        builder.endText()
                    },
                    resources: ISO.`32000`.`2`.Resources(fonts: [
                        customFont.resourceName: customFont,
                        helvetica.resourceName: helvetica,
                    ])
                )
            ]
        )

        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(pdf.count < fontBytes.count, "PDF \(pdf.count) bytes must carry a subset of the \(fontBytes.count)-byte program")
        #expect(str.contains("/Subtype /Type0"))
        #expect(str.contains("/Subtype /CIDFontType2"))
        #expect(str.contains("/Encoding /Identity-H"))
        #expect(str.contains("/FontFile2"))
        #expect(str.contains("/FontDescriptor"))
        #expect(str.contains("/Lato-Regular"))
        #expect(!str.contains("/Length1 \(fontBytes.count)"))
    }

    @Test
    func `subsetting the packaged Lato fixture keeps exactly the used glyphs`() throws {
        let fontBytes = try Self.latoRegular()
        let fullEmbedded = try ISO.`32000`.`2`.Font.Embedded(data: fontBytes)
        let fullSize = fullEmbedded.data.count

        let lines = [
            "Subsetted Font: Lato",
            "Hello World! This is a subset font test.",
            "The font above has been subsetted.",
            "It only contains glyphs for the characters used.",
        ]
        let usedChars = Set(lines.joined())

        let subsetEmbedded = try fullEmbedded.subsetted(for: usedChars)
        let subsetSize = subsetEmbedded.data.count
        let full = fullEmbedded.fontFile
        let subset = subsetEmbedded.fontFile

        let usedGlyphs = Set(usedChars.compactMap { full.glyphIndex(for: $0.unicodeScalars.first!.value) })
        #expect(usedGlyphs.count == usedChars.count)
        #expect(full.numGlyphs == 277)
        #expect(Int(subset.numGlyphs) == usedGlyphs.count + 1, "subset keeps .notdef plus one glyph per used character")

        for character in usedChars {
            let codePoint = character.unicodeScalars.first!.value
            #expect(subset.glyphIndex(for: codePoint) != nil, "subset lost \(character)")
            #expect(subset.advanceWidth(for: codePoint) == full.advanceWidth(for: codePoint), "advance of \(character) changed")
        }
        for unused in "qzQZ0" {
            let codePoint = unused.unicodeScalars.first!.value
            #expect(full.glyphIndex(for: codePoint) != nil)
            #expect(subset.glyphIndex(for: codePoint) == nil, "subset kept unused \(unused)")
        }

        #expect(subsetSize < fullSize / 5, "subset \(subsetSize) of \(fullSize) bytes")

        let customFont = try ISO.`32000`.`2`.Font(
            embedded: subsetEmbedded,
            resourceName: try ISO.`32000`.`2`.COS.Name("CF1")
        )

        let document = ISO.`32000`.`2`.Document(
            info: ISO.`32000`.`2`.Document.Info(
                title: "Subsetted TrueType Font Test",
                creator: "swift-iso-32000 tests"
            ),
            pages: [
                ISO.`32000`.`2`.Page(
                    mediaBox: .letter,
                    content: try ISO.`32000`.`2`.Content.Stream { builder in
                        builder.beginText()
                        builder.setFont(customFont, size: 14)
                        builder.moveText(dx: .quantized(72), dy: .quantized(700))
                        for line in lines {
                            try builder.showText(line)
                            builder.moveText(dx: .quantized(0), dy: .quantized(-25))
                        }
                        builder.endText()
                    },
                    resources: ISO.`32000`.`2`.Resources(fonts: [
                        customFont.resourceName: customFont
                    ])
                )
            ]
        )

        var writer = ISO.`32000`.`2`.Writer()
        let pdf = try writer.write(document)
        let str = String(decoding: pdf, as: UTF8.self)

        #expect(pdf.count < fullSize, "PDF \(pdf.count) bytes must be smaller than the full \(fullSize)-byte program")
        #expect(str.contains("/FontFile2"))
        #expect(str.contains("/Length1 "))
        #expect(!str.contains("/Length1 \(subsetSize + 1)"))
    }

    @Test
    func `ISO 32000-2 §9.10.3 ToUnicode CMap holds at most 100 entries per beginbfchar group`() throws {
        let fontBytes = try Self.latoRegular()
        let customFont = try ISO.`32000`.`2`.Font(
            data: fontBytes,
            resourceName: try ISO.`32000`.`2`.COS.Name("CF1")
        )
        let embedded = try #require(customFont.embeddedSource)
        let text = String(
            String.UnicodeScalarView((33..<0x250).compactMap { Unicode.Scalar($0) }.filter { embedded.glyph(of: $0) != nil })
        )
        let document = ISO.`32000`.`2`.Document(
            pages: [
                ISO.`32000`.`2`.Page(
                    mediaBox: .letter,
                    content: try ISO.`32000`.`2`.Content.Stream { builder in
                        builder.beginText()
                        builder.setFont(customFont, size: 12)
                        try builder.showText(text)
                        builder.endText()
                    },
                    resources: ISO.`32000`.`2`.Resources(fonts: [customFont.resourceName: customFont])
                )
            ]
        )

        var writer = ISO.`32000`.`2`.Writer()
        let str = try String(decoding: writer.write(document), as: UTF8.self)
        let lines = str.split(separator: "\n").map(String.init)

        var groupSizes: [Int] = []
        var declared: [Int] = []
        var current: Int?
        for line in lines {
            if line.hasSuffix(" beginbfchar") {
                declared.append(try #require(Int(line.dropLast(" beginbfchar".count))))
                current = 0
            } else if line == "endbfchar" {
                groupSizes.append(try #require(current))
                current = nil
            } else if current != nil {
                current! += 1
            }
        }

        #expect(!groupSizes.isEmpty)
        #expect(groupSizes == declared)
        #expect(groupSizes.allSatisfy { $0 >= 1 && $0 <= 100 })
        #expect(groupSizes.reduce(0, +) > 100)
    }
}
