import Byte
import ISO
import ISO_32000
import ISO_32000_8_Graphics
import ISO_32000_9_Text

#if Flate
    import Byte
    import ISO_32000_Flate
    import IETF_RFC_1950
    import Testing

    @testable import ISO_32000

    @Suite
    struct `ISO.32000.2.Image Tests` {

        @Test
        func `an image with a soft mask is written with an SMask image`() throws {
            let image = ISO.`32000`.`2`.Image(
                pixelWidth: 2,
                pixelHeight: 1,
                colorSpace: .deviceRGB,
                bitsPerComponent: 8,
                filter: .flateDecode,
                data: IETF.RFC.`1950`.compress([255, 0, 0, 0, 255, 0].map(Byte.init(bitPattern:))),
                softMask: IETF.RFC.`1950`.compress([128, 255].map(Byte.init(bitPattern:)))
            )
            let page = ISO.`32000`.`2`.Page(
                mediaBox: .letter,
                content: ISO.`32000`.`2`.Content.Stream { _ in },
                resources: ISO.`32000`.`2`.Resources(fonts: [:], xObjects: [image.resourceName: image])
            )
            var writer = ISO.`32000`.`2`.Writer()
            let str = try String(decoding: writer.write(ISO.`32000`.`2`.Document(pages: [page])), as: UTF8.self)

            #expect(str.contains("/SMask "))
            #expect(str.ranges(of: "/Subtype /Image").count == 2)
            #expect(str.contains("/ColorSpace /DeviceGray"))
        }

        @Test
        func `a JPEG image has no soft mask`() throws {
            let jpeg: [Byte] = [
                0xFF, 0xD8, 0xFF, 0xC0, 0x00, 0x0B, 0x08, 0x00, 0x01, 0x00, 0x01, 0x01, 0x01, 0x11, 0x00,
            ].map(Byte.init(bitPattern:))
            let image = try ISO.`32000`.`2`.Image(jpeg: jpeg)
            #expect(image.softMask == nil)
        }
    }
#endif
