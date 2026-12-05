public import ASCII
public import Binary
import Formatter
import IEEE_754
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
public import Ordinal
import Standard_Library_Extensions

extension ISO.`32000`.`7`.`3`.`10` {

    public struct IndirectReference: Sendable, Hashable {

        public let objectNumber: Int

        public let generation: Int

        public init(objectNumber: Ordinal, generation: Cardinal = 0) {
            self.objectNumber = Int(bitPattern: objectNumber)
            self.generation = Int(clamping: generation)
        }

        @available(*, deprecated, message: "takes objectNumber: Ordinal, generation: Cardinal")
        @_disfavoredOverload
        public init(objectNumber: some BinaryInteger, generation: some BinaryInteger = Int.zero) {
            self.objectNumber = Int(clamping: objectNumber)
            self.generation = Int(clamping: generation)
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
