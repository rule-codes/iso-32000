import ISO
import ISO_32000

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import ISO_32000_12_Interactive_features
    import ISO_32000_9_Text
    import Testing

    extension Allocations {
        @Test
        func `a page keeps its content`() {
            Self.record("ISO.`32000`.`2`.Page.init(mediaBox:content:resources:annotations:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.Page(content: ISO.`32000`.`2`.Content.Stream()))
            }
        }

        @Test
        func `a writer builds the objects of a document`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(4096)
            Self.record("ISO.`32000`.`2`.Writer.write(_:into:)", expected: 13) {
                var writer = ISO.`32000`.`2`.Writer()
                do { try writer.write(ISO.`32000`.`2`.Document(), into: &buffer) } catch {}
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a written document is one array and its objects`() {
            Self.record("ISO.`32000`.`2`.Writer.write(_:)", expected: 17) {
                var writer = ISO.`32000`.`2`.Writer()
                do { Benchmark.consume(try writer.write(ISO.`32000`.`2`.Document())) } catch {}
            }
        }

        @Test
        func `the bytes of a document are one array and its objects`() {
            Self.record("Swift.Array.init(_:)", expected: 17) {
                do { Benchmark.consume(try [Byte](ISO.`32000`.`2`.Document())) } catch {}
            }
        }
    }
#endif
