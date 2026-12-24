import ISO
import ISO_32000

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import ISO_32000_3_Terms_and_definitions
    import ISO_32000_Annex_D
    import Synchronization
    import Testing

    extension Allocations {
        @Test
        func `a glyph name keeps its bytes`() {
            Self.record("ISO.`32000`.`2`.GlyphName.init(_:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.GlyphName("a"))
            }
        }

        @Test
        func `a glyph name decodes into a string`() {
            Self.record("String.init(_:)", expected: 1) {
                Benchmark.consume(String(ISO.`32000`.`2`.GlyphName.A))
            }
        }

    }
#endif
