import Geometry
import ISO
import ISO_32000
import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics
import Testing

@Suite
struct `ISO.32000.2.Coordinate System Tests` {

    typealias UserSpace = ISO.`32000`.`2`.UserSpace

    static func close(_ a: Double, _ b: Double) -> Bool { abs(a - b) < 0.01 }

    @Test
    func `A length in a physical unit is that many points and reads back`() {
        #expect(Self.close(UserSpace.Length.inches(2).underlying, 144))
        #expect(Self.close(UserSpace.Length.millimeters(25.4).underlying, 72))
        #expect(Self.close(UserSpace.Length.centimeters(2.54).underlying, 72))
        #expect(Self.close(UserSpace.Length.pixels(96).underlying, 72))
        #expect(Self.close(UserSpace.Length.pixels(300, dpi: 300).underlying, 72))
        #expect(Self.close(UserSpace.Length.inch.underlying, 72))
        #expect(Self.close(UserSpace.Length.inches(3).inches.underlying, 3))
        #expect(Self.close(UserSpace.Length.millimeters(10).millimeters.underlying, 10))
        #expect(Self.close(UserSpace.Length.centimeters(5).centimeters.underlying, 5))
    }

    @Test
    func `A width in a physical unit is that many points`() {
        #expect(Self.close(UserSpace.Width.inches(2).underlying, 144))
        #expect(Self.close(UserSpace.Width.millimeters(25.4).underlying, 72))
        #expect(Self.close(UserSpace.Width.centimeters(2.54).underlying, 72))
        #expect(Self.close(UserSpace.Width.pixels(96).underlying, 72))
        #expect(Self.close(UserSpace.Width.inch.underlying, 72))
    }

    @Test
    func `A height in a physical unit is that many points`() {
        #expect(Self.close(UserSpace.Height.inches(2).underlying, 144))
        #expect(Self.close(UserSpace.Height.millimeters(25.4).underlying, 72))
        #expect(Self.close(UserSpace.Height.centimeters(2.54).underlying, 72))
        #expect(Self.close(UserSpace.Height.pixels(96).underlying, 72))
        #expect(Self.close(UserSpace.Height.inch.underlying, 72))
    }

    @Test
    func `Landscape and portrait swap the sides only when they have to`() {
        let a4 = UserSpace.Rectangle.a4
        #expect(Self.close(a4.landscape.width.underlying, 841.890))
        #expect(Self.close(a4.landscape.height.underlying, 595.276))
        #expect(a4.landscape.landscape == a4.landscape)
        #expect(a4.portrait == a4)
        #expect(Self.close(a4.landscape.portrait.width.underlying, 595.276))
    }

    @Test
    func `A rectangle stated from the top left of the page lies below that line`() {
        let rect = UserSpace.Rectangle.fromTopLeft(
            x: .quantized(10),
            topY: .quantized(20),
            width: .quantized(100),
            height: .quantized(50),
            pageTop: .quantized(800)
        )
        #expect(Self.close(rect.llx.underlying, 10))
        #expect(Self.close(rect.ury.underlying, 780))
        #expect(Self.close(rect.height.underlying, 50))
        #expect(Self.close(rect.topY(pageTop: .quantized(800)).underlying, 20))
        let origin = rect.topLeftOrigin(pageTop: .quantized(800))
        #expect(Self.close(origin.x.underlying, 10))
        #expect(Self.close(origin.topY.underlying, 20))
    }

    @Test
    func `A point stated from the top left of the page flips its height`() {
        let point = UserSpace.Coordinate.fromTopLeft(
            x: .quantized(5),
            topY: .quantized(30),
            pageTop: .quantized(800)
        )
        #expect(Self.close(point.y.underlying, 770))
        #expect(Self.close(point.topLeftY(pageTop: .quantized(800)).underlying, 30))
    }
}
