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
            Self.record("ISO.`32000`.Text.init(_:state:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.Text("a"))
            }
        }

        @Test
        func `the width of a text encodes it once`() {
            Self.record("ISO.`32000`.Font.Metrics.width(of:)", expected: 1) {
                do { Benchmark.consume(try ISO.`32000`.Font.Metrics.helvetica.width(of: "a")) } catch {}
            }
        }

        @Test
        func `refusing short font data`() {
            Self.record("ISO.`32000`.Font.Embedded.init(data:)", expected: 1) {
                do { Benchmark.consume(try ISO.`32000`.Font.Embedded(data: [Byte(bitPattern: 1)])) } catch {}
            }
        }

    }
#endif
