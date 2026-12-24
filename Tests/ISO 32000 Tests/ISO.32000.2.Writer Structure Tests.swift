import Byte
import Cardinal
import Foundation
import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import IETF_RFC_3986
import ISO
import ISO_32000
import ISO_32000_12_Interactive_features
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
import Ordinal
import Tagged
import Testing

@testable import ISO_32000_9_Text

extension `ISO.32000.2.Writer Tests` {
    @Suite
    struct Structure {

        static func text(_ document: ISO.`32000`.`2`.Document) throws -> String {
            var writer = ISO.`32000`.`2`.Writer()
            return try String(decoding: writer.write(document), as: UTF8.self)
        }

        static let onePage = [ISO.`32000`.`2`.Page.empty(size: .letter)]

        @Test
        func `writing after existing bytes keeps offsets relative to the document`() throws {
            let document = ISO.`32000`.`2`.Document(
                info: ISO.`32000`.`2`.Document.Info(title: "Offsets"),
                pages: Self.onePage
            )
            var writer = ISO.`32000`.`2`.Writer()
            let fresh = try writer.write(document)

            let prefix = Array("leading bytes that are not part of the PDF\n".utf8).map(Byte.init(bitPattern:))
            var buffer = prefix
            try writer.write(document, into: &buffer)

            #expect(Array(buffer.dropFirst(prefix.count)) == fresh)

            let str = String(decoding: fresh, as: UTF8.self)
            let lines = str.split(separator: "\n", omittingEmptySubsequences: false).map(String.init)
            let startxref = try #require(lines.firstIndex(of: "startxref"))
            let xrefOffset = try #require(Int(lines[startxref + 1]))
            #expect(fresh[xrefOffset...].starts(with: Array("xref\n".utf8).map(Byte.init(bitPattern:))))

            let xrefLine = try #require(lines.firstIndex(of: "xref"))
            let header = lines[xrefLine + 1].split(separator: " ")
            let count = try #require(Int(header[1]))
            let entries = lines[(xrefLine + 3)..<(xrefLine + 2 + count)]
            for (objectNumber, entry) in zip(1..., entries) {
                let offset = try #require(Int(entry.prefix(10)))
                let expected = Array("\(objectNumber) 0 obj\n".utf8).map(Byte.init(bitPattern:))
                #expect(fresh[offset...].starts(with: expected), "object \(objectNumber) at \(offset)")
            }
        }

        @Test
        func `an outline destination past the last page is reported`() throws {
            let document = ISO.`32000`.`2`.Document(
                pages: Self.onePage,
                outline: ISO.`32000`.`2`.Outline.Root(items: [
                    ISO.`32000`.`2`.Outline.Item(title: "Missing", destination: .fit(page: 3))
                ])
            )
            #expect(throws: ISO.`32000`.`2`.Writer.Error.pageOutOfRange(index: 3, pageCount: 1)) {
                try Self.text(document)
            }
        }

        @Test
        func `a destination in a document without pages is reported, not trapped`() throws {
            let document = ISO.`32000`.`2`.Document(
                pages: [],
                outline: ISO.`32000`.`2`.Outline.Root(items: [
                    ISO.`32000`.`2`.Outline.Item(title: "Nowhere", destination: .fit(page: 0))
                ])
            )
            #expect(throws: ISO.`32000`.`2`.Writer.Error.pageOutOfRange(index: 0, pageCount: 0)) {
                try Self.text(document)
            }
        }

        @Test
        func `a link annotation destination past the last page is reported`() throws {
            let link = ISO.`32000`.`2`.Annotation(
                rect: .letter,
                content: .link(ISO.`32000`.`2`.Annotation.Link(destination: .xyz(page: -1, left: nil, top: nil, zoom: nil)))
            )
            let document = ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: .letter, annotations: [link])])
            #expect(throws: ISO.`32000`.`2`.Writer.Error.pageOutOfRange(index: -1, pageCount: 1)) {
                try Self.text(document)
            }
        }

        @Test
        func `a link annotation writes its common entries and its link entries`() throws {
            let link = ISO.`32000`.`2`.Annotation(
                rect: .letter,
                content: .link(
                    ISO.`32000`.`2`.Annotation.Link(uri: try IETF.RFC.`3986`.URI("https://example.com"), highlightMode: .outline)
                ),
                contents: "Example",
                name: "link-1",
                modificationDate: ISO.`32000`.`2`.Date(year: 2026, month: 1, day: 1),
                border: ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border(width: 2, dashArray: [3, 2]),
                color: .rgb(1, 0, 0),
                structParent: 7,
                fillOpacity: 0.5,
                strokeOpacity: 0.25,
                blendMode: .multiply,
                appearance: ISO.`32000`.`2`.InteractiveFeatures.Annotations.Appearance(
                    normal: .subdictionary(["Off": "", "On": "0 0 m 10 10 l S"])
                ),
                appearanceState: "On",
                flags: [.print]
            )
            let str = try Self.text(
                ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: .letter, annotations: [link])])
            )

            #expect(str.contains("/Contents (Example)"))
            #expect(str.contains("/NM (link-1)"))
            #expect(str.contains("/M (D:20260101000000)"))
            #expect(str.contains("/F 4"))
            #expect(str.contains("/H /O"))
            #expect(str.contains("/StructParent 7"))
            #expect(str.contains("/BM /Multiply"))
            #expect(str.contains("/CA "))
            #expect(str.contains("/ca "))
            #expect(str.contains("/C ["))
            #expect(str.contains("/AS /On"))
            #expect(str.contains("/AP <<"))
            #expect(str.contains("/Off "))
            #expect(str.ranges(of: "/Subtype /Form").count == 2)
            #expect(str.contains("0 0 m 10 10 l S"))

            let border = try #require(str.range(of: "/Border ["))
            let entries = str[border.upperBound...].prefix { $0 != "/" && $0 != ">" }
            #expect(entries.filter { $0 == "[" }.count == 1)
        }

        @Test
        func `a non-link annotation is reported instead of written without its entries`() throws {
            let note = ISO.`32000`.`2`.Annotation(rect: .letter, content: .text(ISO.`32000`.`2`.Annotation.Text()))
            let document = ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: .letter, annotations: [note])])
            #expect(throws: ISO.`32000`.`2`.Writer.Error.unsupportedAnnotation(.text)) {
                try Self.text(document)
            }
        }

        @Test
        func `an appearance state that is not a PDF name is reported`() throws {
            let link = ISO.`32000`.`2`.Annotation(
                rect: .letter,
                content: .link(ISO.`32000`.`2`.Annotation.Link(destination: .fit(page: 0))),
                appearanceState: "On Off"
            )
            let document = ISO.`32000`.`2`.Document(pages: [ISO.`32000`.`2`.Page(mediaBox: .letter, annotations: [link])])
            #expect(throws: ISO.`32000`.`2`.Writer.Error.invalidName("On Off")) {
                try Self.text(document)
            }
        }

        @Test
        func `a closed outline item counts its would-be-visible descendants negatively`() throws {
            let closed = ISO.`32000`.`2`.Outline.Item(
                title: "Closed",
                target: .destination(.fit(page: 0)),
                children: [
                    ISO.`32000`.`2`.Outline.Item(
                        title: "A",
                        destination: .fit(page: 0),
                        children: [ISO.`32000`.`2`.Outline.Item(title: "A1", destination: .fit(page: 0))]
                    ),
                    ISO.`32000`.`2`.Outline.Item(title: "B", destination: .fit(page: 0)),
                ],
                isOpen: false
            )
            let str = try Self.text(
                ISO.`32000`.`2`.Document(pages: Self.onePage, outline: ISO.`32000`.`2`.Outline.Root(items: [closed]))
            )
            #expect(str.contains("/Count -3"))
            #expect(str.contains("/Count 1"))
            #expect(!str.contains("/Count 0"))
        }

        @Test
        func `an open outline item counts its visible descendants`() throws {
            let open = ISO.`32000`.`2`.Outline.Item(
                title: "Open",
                destination: .fit(page: 0),
                children: [
                    ISO.`32000`.`2`.Outline.Item(title: "A", destination: .fit(page: 0)),
                    ISO.`32000`.`2`.Outline.Item(title: "B", destination: .fit(page: 0)),
                ]
            )
            let str = try Self.text(
                ISO.`32000`.`2`.Document(pages: Self.onePage, outline: ISO.`32000`.`2`.Outline.Root(items: [open]))
            )
            #expect(str.contains("/Count 2"))
            #expect(str.contains("/Count 3"))
        }

        @Test
        func `outline action targets, colour and flags are written`() throws {
            let items = [
                ISO.`32000`.`2`.Outline.Item(
                    title: "Site",
                    target: .uri(ISO.`32000`.`2`.Action.URI(uri: try IETF.RFC.`3986`.URI("https://example.com"))),
                    color: IEC.`61966`.`2`.`1`.SRGB(r: 1, g: 0, b: 0),
                    flags: .bold
                ),
                ISO.`32000`.`2`.Outline.Item(
                    title: "Next",
                    target: .named(ISO.`32000`.`2`.Action.Named(name: .nextPage))
                ),
                ISO.`32000`.`2`.Outline.Item(
                    title: "Script",
                    target: .javaScript(ISO.`32000`.`2`.Action.JavaScript(script: "app.alert(1)"))
                ),
            ]
            let str = try Self.text(
                ISO.`32000`.`2`.Document(pages: Self.onePage, outline: ISO.`32000`.`2`.Outline.Root(items: items))
            )
            #expect(str.contains("/S /URI"))
            #expect(str.contains("example.com"))
            #expect(str.contains("/S /Named"))
            #expect(str.contains("/N /NextPage"))
            #expect(str.contains("/S /JavaScript"))
            #expect(str.contains("/JS"))
            #expect(str.contains("/C [1 0 0]"))
            #expect(str.contains("/F 2"))
        }

        @Test
        func `bleed, trim and art boxes are written`() throws {
            let page = ISO.`32000`.`2`.Page(
                mediaBox: .letter,
                bleedBox: .letter,
                trimBox: .letter,
                artBox: .letter
            )
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: [page]))
            #expect(str.contains("/BleedBox"))
            #expect(str.contains("/TrimBox"))
            #expect(str.contains("/ArtBox"))
        }

        @Test
        func `viewer preferences that differ from the defaults are written`() throws {
            let viewer = ISO.`32000`.`2`.Viewer(
                hideToolbar: true,
                displayDocTitle: true,
                direction: .rightToLeft,
                print: ISO.`32000`.`2`.Viewer.Print(scaling: .none, numCopies: 2)
            )
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: Self.onePage, viewer: viewer))
            #expect(str.contains("/ViewerPreferences"))
            #expect(str.contains("/HideToolbar true"))
            #expect(str.contains("/DisplayDocTitle true"))
            #expect(str.contains("/Direction /R2L"))
            #expect(str.contains("/PrintScaling /None"))
            #expect(str.contains("/NumCopies 2"))
            #expect(!str.contains("/HideMenubar"))
        }

        @Test
        func `default viewer preferences add nothing`() throws {
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: Self.onePage, viewer: .default))
            #expect(!str.contains("/ViewerPreferences"))
        }

        @Test
        func `a font set in the content stream but absent from the resources is still written`() throws {
            let page = ISO.`32000`.`2`.Page(
                mediaBox: .letter,
                content: try ISO.`32000`.`2`.Content.Stream { builder in
                    builder.beginText()
                    builder.setFont(ISO.`32000`.`2`.Font.courier, size: 12)
                    try builder.showText("Courier")
                    builder.endText()
                }
            )
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: [page]))
            #expect(str.contains("/BaseFont /Courier"))
            #expect(str.contains("/\(ISO.`32000`.`2`.Font.courier.resourceName.rawValue) "))
        }

        @Test
        func `an embedded font shows characters outside WinAnsi through their glyphs`() throws {
            let fontBytes = try `ISO.32000.2.Writer Tests`.latoRegular()
            let embedded = try ISO.`32000`.`2`.Font.Embedded(data: fontBytes)
            let font = try ISO.`32000`.`2`.Font(embedded: embedded, resourceName: try ISO.`32000`.`2`.COS.Name("CF1"))
            let glyph = try #require(embedded.glyph(of: "\u{0141}"))
            let page = ISO.`32000`.`2`.Page(
                mediaBox: .letter,
                content: try ISO.`32000`.`2`.Content.Stream { builder in
                    builder.beginText()
                    builder.setFont(font, size: 12)
                    try builder.showText("\u{0141}")
                    builder.endText()
                },
                resources: ISO.`32000`.`2`.Resources(fonts: [font.resourceName: font])
            )
            let str = try Self.text(ISO.`32000`.`2`.Document(pages: [page]))

            let hex = String(glyph, radix: 16, uppercase: true)
            let code = String(repeating: "0", count: 4 - hex.count) + hex
            #expect(str.contains("<\(code)> <0141>"))
            #expect(str.contains("/W [\(glyph) ["))
            #expect(str.contains("/CIDToGIDMap "))
        }

        @Test
        func `an embedded font refuses characters its glyphs do not cover`() throws {
            let embedded = try ISO.`32000`.`2`.Font.Embedded(data: try `ISO.32000.2.Writer Tests`.latoRegular())
            #expect(throws: ISO.`32000`.`2`.Unencodable(["\u{4E2D}"])) {
                try embedded.glyphCodes(of: "a\u{4E2D}a\u{4E2D}")
            }
        }
    }
}
