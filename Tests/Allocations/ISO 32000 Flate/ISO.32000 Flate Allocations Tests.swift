import ISO
import ISO_32000

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_32000_Flate
    import Synchronization
    import Testing

    extension Allocations {
        @Test
        func `a flate writer keeps its compression closure`() {
            Self.record("ISO.`32000`.Writer.flate(level:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.Writer.flate())
            }
        }

        @Test
        func `refusing a short png`() {
            Self.record("ISO.`32000`.Image.init(png:compressionLevel:)", expected: 2) {
                do { Benchmark.consume(try ISO.`32000`.Image(png: [Byte(bitPattern: 1)])) } catch {}
            }
        }

    }
#endif
