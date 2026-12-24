import ISO
import ISO_32000

#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII
    import Benchmark
    import Binary
    import Byte
    import Formatter
    import IEEE_754
    import ISO_32000_3_Terms_and_definitions
    import ISO_32000_7_Syntax
    import ISO_32000_Annex_D
    import Ordinal
    import Standard_Library_Extensions
    import Synchronization
    import Testing

    extension Allocations {
        @Test
        func `a COS object serializes itself into a buffer with room`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(64)
            Self.record("ISO.`32000`.`2`.COS.Object.serialize(_:into:)", expected: 0) {
                ISO.`32000`.`2`.COS.Object.serialize(.null, into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `an object serializes into a buffer with room`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(64)
            Self.record("ISO.`32000`.`2`.COS.serialize(_:into:)", expected: 0) {
                ISO.`32000`.`2`.COS.serialize(.null, into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a dictionary serializes into a buffer with room`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(64)
            Self.record("ISO.`32000`.`2`.COS.Dictionary.serialize(_:into:)", expected: 0) {
                ISO.`32000`.`2`.COS.Dictionary.serialize(ISO.`32000`.`2`.COS.Dictionary(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a dictionary keeps its entries`() {
            Self.record("ISO.`32000`.`2`.COS.Dictionary.init(dictionaryLiteral:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.COS.Dictionary(dictionaryLiteral: (.f1, .null)))
            }
        }

        @Test
        func `a real formats through one buffer`() {
            Self.record("ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle.format(_:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle().format(1.5))
            }
        }

        @Test
        func `a string value keeps its bytes`() {
            Self.record("ISO.`32000`.`2`.COS.StringValue.init(pdfStringBytes:)", expected: 1) {
                Benchmark.consume(ISO.`32000`.`2`.COS.StringValue(pdfStringBytes: [Byte(bitPattern: 1)]))
            }
        }
    }
#endif
