import Byte
import Foundation
import Geometry
import ISO
import ISO_32000
import ISO_32000_12_Interactive_features
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_9_Text
import Testing

#if Flate
    import ISO_32000_Flate
#endif

@Suite
struct `ISO.32000.Writer Content Tests` {

    static func written(
        _ pages: [ISO.`32000`.Page],
        outline: ISO.`32000`.Outline.Root? = nil
    ) throws -> String {
        let bytes = try [Byte](ISO.`32000`.Document(pages: pages, outline: outline))
        return String(decoding: bytes.map(\.underlying), as: UTF8.self)
    }

    static let rect = ISO.`32000`.UserSpace.Rectangle(
        x: .quantized(0),
        y: .quantized(0),
        width: .quantized(10),
        height: .quantized(10)
    )

    static func image() throws -> ISO.`32000`.Image {
        try ISO.`32000`.Image(
            jpeg: [0xFF, 0xD8, 0xFF, 0xC0, 0x00, 0x11, 0x08, 0x00, 0x01, 0x00, 0x01, 0x03, 0x00, 0x00, 0x00]
                .map { (value: UInt8) in Byte(bitPattern: value) }
        )
    }

    @Test
    func `A drawn image is saved, scaled into its rectangle and painted`() throws {
        let image = try Self.image()
        let stream = ISO.`32000`.Content.Stream { $0.drawImage(image, in: Self.rect) }
        #expect(stream.imagesUsed == [image])
        let text = String(decoding: stream.data.map(\.underlying), as: UTF8.self)
        #expect(text == "q\n10 0 0 10 0 0 cm\n/\(image.resourceName.rawValue) Do\nQ")
    }

    @Test
    func `A page with two streams and two images lists them all`() throws {
        let first = try Self.image()
        let second = try Self.image()
        let streams = [first, second].map { image in
            ISO.`32000`.Content.Stream { $0.drawImage(image, in: Self.rect) }
        }
        var resources = ISO.`32000`.Resources()
        resources.addImage(first)
        resources.addImage(second)
        let text = try Self.written([.init(contents: streams, resources: resources)])
        #expect(text.contains("/Contents ["))
        #expect(text.contains(first.resourceName.rawValue))
        #expect(text.contains(second.resourceName.rawValue))
    }

    @Test
    func `A link writes the corners of its quadrilaterals`() throws {
        let quadrilateral = Geometry<Double, ISO.`32000`.UserSpace>.Quadrilateral(
            a: .init(x: .init(1), y: .init(2)),
            b: .init(x: .init(3), y: .init(4)),
            c: .init(x: .init(5), y: .init(6)),
            d: .init(x: .init(7), y: .init(8))
        )
        let link = ISO.`32000`.Annotation(
            rect: Self.rect,
            content: .link(.init(target: .destination(.fit(page: 0)), quadPoints: [quadrilateral]))
        )
        let text = try Self.written([.init(annotations: [link])])
        #expect(text.contains("/QuadPoints [1 2 3 4 5 6 7 8]"))
    }

    @Test
    func `A destination without a position writes null in its place`() throws {
        let destinations: [ISO.`32000`.Destination] = [
            .xyz(page: 0, left: nil, top: nil, zoom: nil),
            .fitH(page: 0, top: nil),
            .fitV(page: 0, left: nil),
            .fitBH(page: 0, top: nil),
            .fitBV(page: 0, left: nil),
        ]
        let text = try Self.written(
            [.empty()],
            outline: .init(items: destinations.map { .init(title: "t", destination: $0) })
        )
        #expect(text.contains("/XYZ null null null"))
        for name in ["/FitH null", "/FitV null", "/FitBH null", "/FitBV null"] {
            #expect(text.contains(name))
        }
    }

    @Test
    func `An embedded font that shows nothing is still written`() throws {
        let data = try #require(`Lato Regular`.bytes)
        let font = try ISO.`32000`.Font(
            data: data.map { Byte(bitPattern: $0) },
            resourceName: try .init("F99")
        )
        let stream = ISO.`32000`.Content.Stream { $0.setFont(font, size: .init(.init(12))) }
        var resources = ISO.`32000`.Resources()
        resources.addFont(font)
        let text = try Self.written([.init(content: stream, resources: resources)])
        #expect(text.contains("/Type0"))
    }

    @Test
    func `A family without a regular face keeps its own`() throws {
        let font = ISO.`32000`.Font(
            baseFontName: try ISO.`32000`.COS.Name("Mine"),
            resourceName: try ISO.`32000`.COS.Name("F98"),
            metrics: .courier,
            pitch: .fixed,
            weight: .bold,
            style: .normal,
            family: .custom
        )
        #expect(font.regular.weight == .bold)
    }

    #if Flate
        @Test
        func `The flate compression writes what zlib heads`() {
            var output: [Byte] = []
            ISO.`32000`.StreamCompression.flate.compress([Byte(bitPattern: 0x41)], into: &output)
            #expect(output.first == Byte(bitPattern: 0x78))
        }
    #endif
}
