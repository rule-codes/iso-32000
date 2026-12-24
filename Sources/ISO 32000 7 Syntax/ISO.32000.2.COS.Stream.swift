public import ASCII
public import Binary
import Formatter
import IEEE_754
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
import Standard_Library_Extensions

extension ISO.`32000`.`2`.CarouselObjectSystem {

    public struct Stream: Sendable, Hashable {

        public var dictionary: ISO.`32000`.`2`.COS.Dictionary

        public var data: [Byte]

        public init(dictionary: ISO.`32000`.`2`.COS.Dictionary = [:], data: [Byte] = []) {
            self.dictionary = dictionary
            self.data = data
        }

        public init(data: [Byte]) {
            self.dictionary = [:]
            self.data = data
        }
    }
}

extension ISO.`32000`.`2`.COS.Stream: CustomStringConvertible {
    public var description: String {
        "\(dictionary) stream<\(data.count) bytes>"
    }
}

extension ISO.`32000`.`2`.COS.Stream: Binary.Serializable {

    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ stream: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        var dict = stream.dictionary
        dict[.length] = .integer(Int64(stream.data.count))
        ISO.`32000`.`2`.COS.Dictionary.serialize(dict, into: &buffer)

        buffer.append(contentsOf: "\nstream\n".utf8.lazy.map(Byte.init(bitPattern:)))
        buffer.append(contentsOf: stream.data)
        buffer.append(contentsOf: "\nendstream".utf8.lazy.map(Byte.init(bitPattern:)))
    }
}
