import ISO
import ISO_32000

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Cardinal
    import Geometry
    import ISO_14496_22
    import ISO_32000_3_Terms_and_definitions
    import ISO_32000_7_Syntax
    import ISO_32000_8_Graphics
    import ISO_32000_9_Text
    import ISO_32000_Annex_D
    import Ownership
    import Space
    import Synchronization
    import Testing

    extension Allocations {
        @Test
        func `a text keeps its encoded bytes`() {
            Self.record("ISO.`32000`.`2`.Text.init(_:state:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.Text("a"))
            }
        }

        @Test
        func `the width of a text makes no copy of it`() {
            Self.record("ISO.`32000`.`2`.Font.Metrics.width(of: String)", expected: 0) {
                do { Benchmark.consume(try ISO.`32000`.`2`.Font.Metrics.helvetica.width(of: "a")) } catch {}
            }
        }

        @Test
        func `refusing short font data`() {
            Self.record("ISO.`32000`.`2`.Font.Embedded.init(data:)", expected: 1) {
                do { Benchmark.consume(try ISO.`32000`.`2`.Font.Embedded(data: [Byte(bitPattern: 1)])) } catch {}
            }
        }

        @Test
        func `a builder keeps what setFillColorGray(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setFillColorGray(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setFillColorGray(0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setStrokeColorGray(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setStrokeColorGray(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setStrokeColorGray(0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setFillColorRGB(r:g:b:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setFillColorRGB(r:g:b:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setFillColorRGB(r: 0.5, g: 0.5, b: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setStrokeColorRGB(r:g:b:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setStrokeColorRGB(r:g:b:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setStrokeColorRGB(r: 0.5, g: 0.5, b: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setFillColorCMYK(c:m:y:k:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setFillColorCMYK(c:m:y:k:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setFillColorCMYK(c: 0.5, m: 0.5, y: 0.5, k: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setStrokeColorCMYK(c:m:y:k:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setStrokeColorCMYK(c:m:y:k:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setStrokeColorCMYK(c: 0.5, m: 0.5, y: 0.5, k: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setTextLeading(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setTextLeading(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setTextLeading(.inch)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setCharacterSpacing(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setCharacterSpacing(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setCharacterSpacing(.inch)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setWordSpacing(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setWordSpacing(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setWordSpacing(.inch)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setMiterLimit(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setMiterLimit(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setMiterLimit(.inch)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setLineWidth(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.setLineWidth(_:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.setLineWidth(.inch)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what rectangle(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.rectangle(_:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.rectangle(.a4)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what paintXObject(name:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.paintXObject(name:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.paintXObject(name: .f1)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what beginMarkedContent(tag:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.beginMarkedContent(tag:)", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.beginMarkedContent(tag: .f1)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what beginMarkedContent(tag:properties:) writes`() {
            let properties = ISO.`32000`.`2`.COS.Dictionary()
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.beginMarkedContent(tag:properties:)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.beginMarkedContent(tag: .f1, properties: properties)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what showText(_: [Byte]) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.showText(_: [Byte])", expected: 1) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.showText([Byte(bitPattern: 1)])
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps the text it encodes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.showText(_: String)", expected: 2) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                do { try builder.showText("a") } catch {}
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what beginActualTextSpan(_:) writes`() {
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.beginActualTextSpan(_:)", expected: 5) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.beginActualTextSpan("a")
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps the image it draws`() {
            let image = ISO.`32000`.`2`.Image(
                pixelWidth: Cardinal.one,
                pixelHeight: Cardinal.one,
                colorSpace: .deviceGray,
                bitsPerComponent: Cardinal.one,
                filter: .dctDecode,
                data: [Byte(bitPattern: 1)]
            )
            Self.record("ISO.`32000`.`2`.Content.Stream.Builder.drawImage(_:in:)", expected: 4) {
                var builder = ISO.`32000`.`2`.Content.Stream.Builder()
                builder.drawImage(image, in: .a4)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `the metrics of a font keep its widths`() {
            let fontFile = ISO.`14496-22`.FontFile(
                data: [Byte(bitPattern: 1)],
                head: ISO.`14496-22`.HeadTable(),
                hhea: ISO.`14496-22`.HheaTable(ascender: 1, descender: 1, lineGap: 1, advanceWidthMax: 1, numberOfHMetrics: 1),
                hmtx: ISO.`14496-22`.HmtxTable(
                    hMetrics: [ISO.`14496-22`.LongHorMetric(advanceWidth: 1, leftSideBearing: 1)],
                    leftSideBearings: [1],
                    numberOfHMetrics: 1
                ),
                maxp: ISO.`14496-22`.MaxpTable(numGlyphs: 1),
                cmap: ISO.`14496-22`.CmapTable(
                    version: 1,
                    encodingRecords: [ISO.`14496-22`.EncodingRecord(platformID: .unicode, encodingID: 1, subtableOffset: 1)],
                    unicodeMapping: [1: 1]
                ),
                name: ISO.`14496-22`.NameTable(format: 1, nameRecords: [], strings: [:]),
                post: ISO.`14496-22`.PostTable(
                    version: ISO.`14496-22`.Fixed(integer: 1, fraction: 1),
                    italicAngle: 1.5,
                    underlinePosition: 1,
                    underlineThickness: 1,
                    isFixedPitch: true
                )
            )
            Self.record("ISO.`32000`.`2`.Font.Metrics.init(fontFile:)", expected: 2) {
                Benchmark.consume(ISO.`32000`.`2`.Font.Metrics(fontFile: fontFile))
            }
        }

        @Test
        func `a font keeps its parts in one box`() {
            Self.record("ISO.`32000`.`2`.Font.init(baseFontName:resourceName:metrics:pitch:weight:style:family:embeddedSource:)", expected: 1) {
                Benchmark.consume(
                    ISO.`32000`.`2`.Font(
                        baseFontName: .f1,
                        resourceName: .f1,
                        metrics: .helvetica,
                        pitch: .fixed,
                        weight: .regular,
                        style: .normal,
                        family: .helvetica
                    )
                )
            }
        }
    }
#endif
