import ISO
import ISO_32000

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Cardinal
    import Finite
    import Geometry
    import IEC_61966
    import ISO_32000_3_Terms_and_definitions
    import ISO_32000_7_Syntax
    import ISO_32000_8_Graphics
    import Interval
    import Numeric
    import Quantizer
    import Space
    import Synchronization
    import Tagged
    import Testing

    extension Allocations {
        @Test
        func `a stack keeps its states`() {
            Self.record("ISO.`32000`.`2`.Graphics.State.Stack.init(initial:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.Graphics.State.Stack<Int>(initial: 1))
            }
        }

        @Test
        func `refusing a short jpeg`() {
            Self.record("ISO.`32000`.`2`.Image.init(jpeg:)", expected: 1) {
                do { Benchmark.consume(try ISO.`32000`.`2`.Image(jpeg: [Byte(bitPattern: 1)])) } catch {}
            }
        }

        @Test
        func `a rectangle's object keeps its four numbers`() {
            Self.record("ISO.`32000`.`2`.COS.Object.init(_:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.COS.Object(ISO.`32000`.`2`.UserSpace.Rectangle.a4))
            }
        }
    }
#endif
