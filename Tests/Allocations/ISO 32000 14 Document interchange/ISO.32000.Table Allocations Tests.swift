import ISO
import ISO_32000

#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Binary
    import Byte
    import Cardinal
    import ISO_32000_14_Document_interchange
    import ISO_32000_3_Terms_and_definitions
    import ISO_32000_7_Syntax
    import Standard_Library_Extensions
    import Synchronization
    import Testing

    extension Allocations {
        @Test
        func `a TBody builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.TBody.serialize(_:into:)", expected: 2) {
                ISO.`32000`.TBody.serialize(ISO.`32000`.TBody(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a TD builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.TD.serialize(_:into:)", expected: 2) {
                ISO.`32000`.TD.serialize(ISO.`32000`.TD(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a TFoot builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.TFoot.serialize(_:into:)", expected: 2) {
                ISO.`32000`.TFoot.serialize(ISO.`32000`.TFoot(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a TH builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.TH.serialize(_:into:)", expected: 2) {
                ISO.`32000`.TH.serialize(ISO.`32000`.TH(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a THead builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.THead.serialize(_:into:)", expected: 2) {
                ISO.`32000`.THead.serialize(ISO.`32000`.THead(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a TR builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.TR.serialize(_:into:)", expected: 2) {
                ISO.`32000`.TR.serialize(ISO.`32000`.TR(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a Table builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.Table.serialize(_:into:)", expected: 2) {
                ISO.`32000`.Table.serialize(ISO.`32000`.Table(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a caption builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.`14`.`8`.`4`.`8`.`4`.Caption.serialize(_:into:)", expected: 2) {
                ISO.`32000`.`14`.`8`.`4`.`8`.`4`.Caption.serialize(.init(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

    }
#endif
