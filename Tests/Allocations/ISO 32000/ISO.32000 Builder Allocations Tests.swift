import ISO
import ISO_32000

#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII
    import Benchmark
    import Binary
    import Byte
    import Formatter
    import Geometry
    import IEC_61966
    import IETF_RFC_3986
    import IETF_RFC_4648
    import IETF_RFC_5646
    import ISO_32000
    import ISO_32000_12_Interactive_features
    import ISO_32000_14_Document_interchange
    import ISO_32000_3_Terms_and_definitions
    import ISO_32000_7_Syntax
    import ISO_32000_8_Graphics
    import ISO_32000_9_Text
    import ISO_32000_Annex_D
    import ISO_9899
    import Ordinal
    import Ownership
    import Standard_Library_Extensions
    import Synchronization
    import Testing

    extension Allocations {
        @Test
        func `a builder keeps what setFillColorGray(_:) writes`() {
            Self.record("ISO.`32000`.Content.Stream.Builder.setFillColorGray(_:)", expected: 1) {
                var builder = ISO.`32000`.Content.Stream.Builder()
                builder.setFillColorGray(0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setStrokeColorGray(_:) writes`() {
            Self.record("ISO.`32000`.Content.Stream.Builder.setStrokeColorGray(_:)", expected: 1) {
                var builder = ISO.`32000`.Content.Stream.Builder()
                builder.setStrokeColorGray(0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setFillColorRGB(r:g:b:) writes`() {
            Self.record("ISO.`32000`.Content.Stream.Builder.setFillColorRGB(r:g:b:)", expected: 2) {
                var builder = ISO.`32000`.Content.Stream.Builder()
                builder.setFillColorRGB(r: 0.5, g: 0.5, b: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setStrokeColorRGB(r:g:b:) writes`() {
            Self.record("ISO.`32000`.Content.Stream.Builder.setStrokeColorRGB(r:g:b:)", expected: 2) {
                var builder = ISO.`32000`.Content.Stream.Builder()
                builder.setStrokeColorRGB(r: 0.5, g: 0.5, b: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setFillColorCMYK(c:m:y:k:) writes`() {
            Self.record("ISO.`32000`.Content.Stream.Builder.setFillColorCMYK(c:m:y:k:)", expected: 2) {
                var builder = ISO.`32000`.Content.Stream.Builder()
                builder.setFillColorCMYK(c: 0.5, m: 0.5, y: 0.5, k: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what setStrokeColorCMYK(c:m:y:k:) writes`() {
            Self.record("ISO.`32000`.Content.Stream.Builder.setStrokeColorCMYK(c:m:y:k:)", expected: 2) {
                var builder = ISO.`32000`.Content.Stream.Builder()
                builder.setStrokeColorCMYK(c: 0.5, m: 0.5, y: 0.5, k: 0.5)
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps what beginActualTextSpan(_:) writes`() {
            Self.record("ISO.`32000`.Content.Stream.Builder.beginActualTextSpan(_:)", expected: 5) {
                var builder = ISO.`32000`.Content.Stream.Builder()
                builder.beginActualTextSpan("a")
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a builder keeps the text it encodes`() {
            Self.record("ISO.`32000`.Content.Stream.Builder.showText(_:)", expected: 2) {
                var builder = ISO.`32000`.Content.Stream.Builder()
                do { try builder.showText("a") } catch {}
                Benchmark.consume(builder)
            }
        }

        @Test
        func `a page keeps its content`() {
            Self.record("ISO.`32000`.Page.init(mediaBox:content:resources:annotations:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.Page(content: ISO.`32000`.Content.Stream()))
            }
        }

        @Test
        func `a string value keeps its bytes`() {
            Self.record("ISO.`32000`.COS.StringValue.init(pdfStringBytes:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.COS.StringValue(pdfStringBytes: [Byte(bitPattern: 1)]))
            }
        }

        @Test
        func `a writer builds the objects of a document`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(4096)
            Self.record("ISO.`32000`.Writer.write(_:into:)", expected: 13) {
                var writer = ISO.`32000`.Writer()
                do { try writer.write(ISO.`32000`.Document(), into: &buffer) } catch {}
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a written document is one array and its objects`() {
            Self.record("ISO.`32000`.Writer.write(_:)", expected: 17) {
                var writer = ISO.`32000`.Writer()
                do { Benchmark.consume(try writer.write(ISO.`32000`.Document())) } catch {}
            }
        }

        @Test
        func `the bytes of a document are one array and its objects`() {
            Self.record("Swift.Array.init(_:)", expected: 17) {
                do { Benchmark.consume(try [Byte](ISO.`32000`.Document())) } catch {}
            }
        }

    }
#endif
