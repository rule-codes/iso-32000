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
            Self.record("ISO.`32000`.`2`.Writer.flate(level:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.Writer.flate())
            }
        }

    }
#endif
