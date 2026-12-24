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
            Self.record("ISO.`32000`.`2`.TBody.serialize(_:into:)", expected: 2) {
                ISO.`32000`.`2`.TBody.serialize(ISO.`32000`.`2`.TBody(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a TD builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.`2`.TD.serialize(_:into:)", expected: 2) {
                ISO.`32000`.`2`.TD.serialize(ISO.`32000`.`2`.TD(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a TFoot builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.`2`.TFoot.serialize(_:into:)", expected: 2) {
                ISO.`32000`.`2`.TFoot.serialize(ISO.`32000`.`2`.TFoot(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a TH builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.`2`.TH.serialize(_:into:)", expected: 2) {
                ISO.`32000`.`2`.TH.serialize(ISO.`32000`.`2`.TH(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a THead builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.`2`.THead.serialize(_:into:)", expected: 2) {
                ISO.`32000`.`2`.THead.serialize(ISO.`32000`.`2`.THead(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a TR builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.`2`.TR.serialize(_:into:)", expected: 2) {
                ISO.`32000`.`2`.TR.serialize(ISO.`32000`.`2`.TR(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a Table builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.`2`.Table.serialize(_:into:)", expected: 2) {
                ISO.`32000`.`2`.Table.serialize(ISO.`32000`.`2`.Table(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

        @Test
        func `a caption builds its dictionary to serialize`() {
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.StandardStructureTypes.OtherStructureTypes.CaptionStructureType.Caption.serialize(_:into:)", expected: 2) {
                ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.StandardStructureTypes.OtherStructureTypes.CaptionStructureType.Caption.serialize(.init(), into: &buffer)
                buffer.removeAll(keepingCapacity: true)
            }
        }

    }
#endif
