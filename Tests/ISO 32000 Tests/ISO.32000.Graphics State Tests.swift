import Byte
import Cardinal
import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import ISO
import ISO_32000
import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics
import ISO_32000_9_Text
import Testing

@Suite
struct `ISO.32000.Graphics State Tests` {

    typealias Stack = ISO.`32000`.Graphics.State.Stack<ISO.`32000`.GraphicsState>

    @Test
    func `A restore gives back what a save kept and never drops the first state`() {
        var stack = Stack(initial: .init())
        #expect(stack.depth == 1)
        stack.setLineWidth(.quantized(3))
        stack.save()
        stack.setLineWidth(.quantized(9))
        #expect(stack.depth == 2)
        let restored = stack.restore()
        #expect(restored)
        #expect(stack.current.lineWidth == .quantized(3))
        let refused = !stack.restore()
        #expect(refused)
        #expect(stack.depth == 1)
        stack.duplicate()
        #expect(stack.depth == 2)
        #expect(stack.extract().lineWidth == .quantized(3))
        #expect(stack.extend { $0.depth } == 2)
    }

    @Test
    func `A saved state lasts as long as its body`() {
        var stack = Stack(initial: .init())
        let depth = stack.withSavedState { inner in
            inner.current.lineWidth = .quantized(7)
            return inner.depth
        }
        #expect(depth == 2)
        #expect(stack.depth == 1)
        #expect(stack.current.lineWidth == .quantized(1))
    }

    @Test
    func `The setters change the current state`() {
        var stack = Stack(initial: .init())
        stack.setFillColor(.white)
        stack.setStrokeColor(.gray(0.5))
        stack.setLineCap(.round)
        stack.setLineJoin(.bevel)
        stack.setDashPattern(.init(array: [3, 1], phase: 2))
        stack.setFontSize(.init(.init(12)))
        stack.setLeading(.init(14))
        stack.setRise(.init(2))
        stack.setCharacterSpacing(.init(1))
        stack.setWordSpacing(.init(3))
        #expect(stack.current.nonstrokingColor == .white)
        #expect(stack.current.strokingColor == .gray(0.5))
        #expect(stack.current.lineCap == .round)
        #expect(stack.current.lineJoin == .bevel)
        #expect(stack.current.dashPattern.array == [3, 1])
        #expect(stack.current.dashPattern.phase == 2)
        #expect(stack.current.textState.fontSize == .init(.init(12)))
        #expect(stack.current.textState.leading == .init(14))
        #expect(stack.current.textState.rise == .init(2))
        #expect(stack.current.textState.characterSpacing == .init(1))
        #expect(stack.current.textState.wordSpacing == .init(3))
    }

    @Test
    func `The transforms multiply into the matrix`() {
        var stack = Stack(initial: .init())
        stack.concatenate(.identity)
        #expect(stack.current.ctm == .identity)
        stack.translate(dx: .quantized(10), dy: .quantized(20))
        #expect(stack.current.ctm[0, 2] == 10)
        #expect(stack.current.ctm[1, 2] == 20)
        stack.scale(x: .quantized(2), y: .quantized(3))
        #expect(stack.current.ctm[0, 0] == 2)
        #expect(stack.current.ctm[1, 1] == 3)
        var turned = Stack(initial: .init())
        turned.rotate(Angle.Radian.Value<Double>(0))
        #expect(turned.current.ctm == .identity)
    }

    @Test
    func `A device dependent state starts with its defaults`() {
        let state = ISO.`32000`.Graphics.State.Device.Dependent()
        #expect(!state.strokingOverprint && !state.nonstrokingOverprint)
        #expect(state.overprintMode == 0)
        #expect(state.flatness == 1)
        #expect(state.smoothness == nil && state.halftoneOrigin == nil)
    }

    @Test
    func `A device independent state keeps what it is given`() {
        let state = ISO.`32000`.GraphicsState(textState: .init(), lineWidth: .quantized(4), strokeAdjustment: true)
        #expect(state.lineWidth == .quantized(4))
        #expect(state.strokeAdjustment)
        #expect(state.miterLimit == .init(10))
    }

    @Test
    func `The references and the soft mask keep their kind`() {
        let blend = ISO.`32000`.Graphics.State.Blend(mode: .normal)
        #expect(blend.mode == .normal)
        #expect(ISO.`32000`.Graphics.State.FunctionReference(type: .stitching).type == .stitching)
        #expect(ISO.`32000`.Graphics.State.HalftoneReference(type: .type5).type == .type5)
        #expect(ISO.`32000`.Graphics.State.SoftMask(subtype: .alpha).subtype == .alpha)
    }

    @Test
    func `A colour says its space and its components`() {
        let gray = ISO.`32000`.Color.gray(0.5)
        let rgb = ISO.`32000`.Color.rgb(r: 1, g: 0, b: 0)
        let cmyk = ISO.`32000`.Color.cmyk(c: 0, m: 1, y: 1, k: 0)
        #expect([gray, rgb, cmyk].map(\.colorSpaceName) == ["DeviceGray", "DeviceRGB", "DeviceCMYK"])
        #expect([gray, rgb, cmyk].map(\.componentCount) == [1, 3, 4])
        #expect([gray, rgb, cmyk].map(\.components) == [[0.5], [1, 0, 0], [0, 1, 1, 0]])
        #expect(gray.toRGB == .rgb(r: 0.5, g: 0.5, b: 0.5))
        #expect(rgb.toRGB == rgb)
        #expect(cmyk.toRGB == rgb)
        #expect(gray.toGray == gray)
        #expect(rgb.toGray == .gray(0.2126))
        #expect(cmyk.toGray == .gray(0.2126))
    }

    @Test
    func `A colour goes to sRGB and back`() throws {
        #expect(IEC.`61966`.`2`.`1`.SRGB(ISO.`32000`.Color.gray(1)).r == 1)
        #expect(IEC.`61966`.`2`.`1`.SRGB(ISO.`32000`.Color.rgb(r: 0, g: 1, b: 0)).g == 1)
        #expect(IEC.`61966`.`2`.`1`.SRGB(ISO.`32000`.Color.cmyk(c: 0, m: 0, y: 0, k: 1)).b == 0)
        let white = ISO.`32000`.Color(IEC.`61966`.`2`.`1`.SRGB(r: 1, g: 1, b: 1))
        #expect(white == .rgb(r: 1, g: 1, b: 1))
        let hsl = try ISO.`32000`.Color(hue: .init(0), saturation: .init(0), lightness: .init(1))
        #expect(hsl == white)
        let hwb = try ISO.`32000`.Color(hue: .init(0), whiteness: .init(1), blackness: .init(0))
        #expect(hwb == white)
    }

    @Test
    func `An image is its own even with the same pixels`() {
        let data = [Byte(bitPattern: 0)]
        let make = {
            ISO.`32000`.Image(
                pixelWidth: Cardinal(UInt(1)),
                pixelHeight: Cardinal(UInt(1)),
                colorSpace: .deviceGray,
                bitsPerComponent: Cardinal(UInt(8)),
                filter: .dctDecode,
                data: data
            )
        }
        let first = make()
        let second = make()
        #expect(first == first)
        #expect(first != second)
        #expect(Set([first, second]).count == 2)
        #expect(first.resourceName != second.resourceName)
        #expect(first.pixelWidth == 1 && first.bitsPerComponent == 8)
        #expect([ISO.`32000`.Image.Color.Space.deviceGray, .deviceRGB, .deviceCMYK].map(\.components) == [1, 3, 4])
    }

    static func jpeg(components: UInt8) -> [Byte] {
        let header: [UInt8] = [0xFF, 0xD8, 0xFF, 0xE0, 0x00, 0x02, 0xFF, 0xD0, 0xFF, 0xC0, 0x00, 0x11, 0x08]
        let size: [UInt8] = [0x00, 0x02, 0x00, 0x03, components, 0x00, 0x00, 0x00]
        return (header + size).map { Byte(bitPattern: $0) }
    }

    @Test
    func `A JPEG gives its size and colour space`() throws {
        let image = try ISO.`32000`.Image(jpeg: Self.jpeg(components: 3))
        #expect(image.pixelWidth == 3 && image.pixelHeight == 2)
        #expect(image.colorSpace == .deviceRGB)
        #expect(try ISO.`32000`.Image(jpeg: Self.jpeg(components: 1)).colorSpace == .deviceGray)
        #expect(try ISO.`32000`.Image(jpeg: Self.jpeg(components: 4)).colorSpace == .deviceCMYK)
    }

    @Test
    func `A broken JPEG is refused`() {
        let bytes = { (values: [UInt8]) in values.map { Byte(bitPattern: $0) } }
        for data in [
            bytes([0x00, 0x00]),
            Self.jpeg(components: 2),
            bytes([0xFF, 0xD8, 0xFF, 0xC0, 0x00]),
            bytes([0xFF, 0xD8, 0xFF, 0xE0, 0x00]),
            bytes([0xFF, 0xD8, 0x00, 0xFF, 0xFF, 0x00]),
        ] {
            #expect(throws: ISO.`32000`.Image.Parse.Error.self) { try ISO.`32000`.Image(jpeg: data) }
        }
    }
}
