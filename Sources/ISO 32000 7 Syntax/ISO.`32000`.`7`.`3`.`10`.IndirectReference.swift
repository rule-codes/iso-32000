public import ASCII
public import Binary
import Formatter
import IEEE_754
import ISO_32000_Annex_D
public import ISO_32000_Shared
import Standard_Library_Extensions

extension ISO.`32000`.`7`.`3`.`10` {

    public struct IndirectReference: Sendable, Hashable {

        public let objectNumber: Int

        public let generation: Int

        public init(objectNumber: Int, generation: Int = 0) {
            self.objectNumber = objectNumber
            self.generation = generation
        }
    }
}

#if !hasFeature(Embedded)
    extension ISO.`32000`.`7`.`3`.`10`.IndirectReference: Codable {}
#endif

extension ISO.`32000`.`7`.`3`.`10`.IndirectReference: CustomStringConvertible {
    public var description: String {
        "\(objectNumber) \(generation) R"
    }
}

extension ISO.`32000`.`7`.`3`.`10`.IndirectReference: Binary.Serializable {

    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ ref: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: "\(ref.objectNumber) \(ref.generation) R".utf8.map(Byte.init(bitPattern:)))
    }
}
