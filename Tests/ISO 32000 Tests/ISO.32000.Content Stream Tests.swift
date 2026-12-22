import Byte
import Geometry
import ISO
import ISO_32000
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_9_Text
import Testing

@Suite
struct `ISO.32000.Content Stream Tests` {

    typealias Builder = ISO.`32000`.Content.Stream.Builder

    static func text(_ build: (inout Builder) -> Void) -> String {
        let stream = ISO.`32000`.Content.Stream { builder in build(&builder) }
        var bytes: [Byte] = []
        ISO.`32000`.Content.Stream.serialize(stream, into: &bytes)
        return String(decoding: bytes.map(\.underlying), as: UTF8.self)
    }

    @Test
    func `An empty stream holds nothing`() {
        let stream = ISO.`32000`.Content.Stream()
        #expect(stream.data.isEmpty)
        #expect(stream.fontsUsed.isEmpty)
        #expect(stream.imagesUsed.isEmpty)
        #expect(stream.glyphsUsed.isEmpty)
    }

    @Test
    func `The graphics state operators are the letters of table 56`() {
        #expect(
            Self.text {
                $0.saveGraphicsState()
                $0.restoreGraphicsState()
            } == "q\nQ"
        )
        #expect(
            Self.text {
                $0.setLineWidth(.quantized(2))
                $0.setLineCap(.round)
                $0.setLineJoin(.bevel)
                $0.setMiterLimit(.quantized(4))
                $0.setDashPattern(array: [.quantized(3), .quantized(1)], phase: .quantized(0))
            } == "2 w\n1 J\n2 j\n4 M\n[3 1] 0 d"
        )
    }

    @Test
    func `The transformation operators write one cm each`() {
        #expect(
            Self.text { $0.transform(a: 2, b: 0, c: 0, d: 3, e: .quantized(4), f: .quantized(5)) }
                == "2 0 0 3 4 5 cm"
        )
        #expect(Self.text { $0.translate(dx: .quantized(4), dy: .quantized(5)) } == "1 0 0 1 4 5 cm")
        #expect(Self.text { $0.scale(x: 2, y: 3) } == "2 0 0 3 0 0 cm")
        #expect(
            Self.text { $0.translate(ISO.`32000`.UserSpace.Vector<2>(dx: .quantized(6), dy: .quantized(7))) }
                == "1 0 0 1 6 7 cm"
        )
    }

    @Test
    func `A rotation writes its cosine and sine`() {
        let radians = Self.text { $0.rotate(Angle.Radian.Value<Double>(0)) }
        #expect(radians.hasSuffix(" cm"))
        #expect(radians.hasPrefix("1 0 "))
        let degrees = Self.text { $0.rotate(Angle.Degree.Value<Double>(0)) }
        #expect(degrees == radians)
    }

    @Test
    func `The colour operators follow table 73`() {
        #expect(
            Self.text {
                $0.setStrokeColorGray(0.5)
                $0.setFillColorGray(1)
                $0.setStrokeColorRGB(r: 1, g: 0, b: 0)
                $0.setFillColorRGB(r: 0, g: 1, b: 0)
                $0.setStrokeColorCMYK(c: 1, m: 0, y: 0, k: 0)
                $0.setFillColorCMYK(c: 0, m: 0, y: 0, k: 1)
            } == "0.5 G\n1 g\n1 0 0 RG\n0 1 0 rg\n1 0 0 0 K\n0 0 0 1 k"
        )
    }

    @Test
    func `The path construction operators follow table 58`() {
        #expect(
            Self.text {
                $0.moveTo(x: .quantized(1), y: .quantized(2))
                $0.lineTo(x: .quantized(3), y: .quantized(4))
                $0.curveTo(
                    x1: .quantized(1),
                    y1: .quantized(2),
                    x2: .quantized(3),
                    y2: .quantized(4),
                    x3: .quantized(5),
                    y3: .quantized(6)
                )
                $0.rectangle(x: .quantized(1), y: .quantized(2), width: .quantized(3), height: .quantized(4))
                $0.closePath()
            } == "1 2 m\n3 4 l\n1 2 3 4 5 6 c\n1 2 3 4 re\nh"
        )
        #expect(
            Self.text {
                $0.moveTo(.init(x: .quantized(1), y: .quantized(2)))
                $0.lineTo(.init(x: .quantized(3), y: .quantized(4)))
                $0.curveTo(
                    control1: .init(x: .quantized(1), y: .quantized(2)),
                    control2: .init(x: .quantized(3), y: .quantized(4)),
                    end: .init(x: .quantized(5), y: .quantized(6))
                )
                $0.rectangle(.init(x: .quantized(1), y: .quantized(2), width: .quantized(3), height: .quantized(4)))
            } == "1 2 m\n3 4 l\n1 2 3 4 5 6 c\n1 2 3 4 re"
        )
    }

    @Test
    func `A circle is a move, four curves and a close`() throws {
        let circle = try ISO.`32000`.UserSpace.Circle(
            center: .init(x: .quantized(0), y: .quantized(0)),
            radius: .quantized(10)
        )
        let written = Self.text { $0.circle(circle) }
        let lines = written.split(separator: "\n")
        #expect(lines.count == 6)
        #expect(lines.first == "10 0 m")
        #expect(lines.dropFirst().dropLast().allSatisfy { $0.hasSuffix(" c") })
        #expect(lines.last == "h")
    }

    @Test
    func `The painting and clipping operators follow tables 59 and 60`() {
        #expect(
            Self.text {
                $0.stroke()
                $0.closeAndStroke()
                $0.fill()
                $0.fillEvenOdd()
                $0.fillAndStroke()
                $0.endPath()
                $0.clip()
                $0.clipEvenOdd()
            } == "S\ns\nf\nf*\nB\nn\nW\nW*"
        )
    }

    @Test
    func `The text operators follow tables 103 to 107`() {
        #expect(
            Self.text {
                $0.beginText()
                $0.moveText(dx: .quantized(1), dy: .quantized(2))
                $0.moveTextWithLeading(dx: .quantized(3), dy: .quantized(4))
                $0.moveText(ISO.`32000`.UserSpace.Vector<2>(dx: .quantized(5), dy: .quantized(6)))
                $0.setTextMatrix(a: 1, b: 0, c: 0, d: 1, e: .quantized(7), f: .quantized(8))
                $0.nextLine()
                $0.setTextLeading(.quantized(12))
                $0.setCharacterSpacing(.quantized(1))
                $0.setWordSpacing(.quantized(2))
                $0.setHorizontalScaling(100)
                $0.setTextRise(.quantized(3))
                $0.endText()
            } == "BT\n1 2 Td\n3 4 TD\n5 6 Td\n1 0 0 1 7 8 Tm\nT*\n12 TL\n1 Tc\n2 Tw\n100 Tz\n3 Ts\nET"
        )
    }

    @Test
    func `Setting a font records it and writes its resource name`() {
        let stream = ISO.`32000`.Content.Stream { builder in
            builder.setFont(ISO.`32000`.Font.helvetica, size: .init(.init(12)))
            builder.showText([Byte(bitPattern: 0x41)])
        }
        #expect(stream.fontsUsed == [ISO.`32000`.Font.helvetica])
        #expect(stream.glyphsUsed.isEmpty)
        let written = String(decoding: stream.data.map(\.underlying), as: UTF8.self)
        #expect(written.hasSuffix("12 Tf\n(A) Tj"))
    }

    @Test
    func `Marked content and XObjects carry their names`() {
        #expect(
            Self.text {
                $0.beginMarkedContent(tag: .span)
                $0.endMarkedContent()
                $0.paintXObject(name: .span)
            } == "/Span BMC\nEMC\n/Span Do"
        )
        let written = Self.text {
            $0.beginMarkedContent(tag: .span, properties: [.actualText: .string("fi")])
            $0.endMarkedContent()
            $0.beginActualTextSpan("fi")
            $0.endActualTextSpan()
        }
        let lines = written.split(separator: "\n")
        #expect(lines.count == 4)
        #expect(lines[0] == lines[2])
        #expect(lines[0].hasPrefix("/Span ") && lines[0].hasSuffix(" BDC"))
        #expect(lines[1] == "EMC" && lines[3] == "EMC")
    }

    @Test
    func `An affine transform writes its six numbers`() {
        let identity = ISO.`32000`.Transform<ISO.`32000`.Space>.identity
        #expect(Self.text { $0.transform(identity) } == "1 0 0 1 0 0 cm")
        #expect(Self.text { $0.setTextMatrix(identity) } == "1 0 0 1 0 0 Tm")
    }
}
