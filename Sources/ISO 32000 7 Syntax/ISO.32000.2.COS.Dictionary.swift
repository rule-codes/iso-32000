public import ASCII
public import Binary
import Formatter
import IEEE_754
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
import Standard_Library_Extensions

extension ISO.`32000`.`2`.COS {

    public struct Dictionary: Sendable, Hashable {
        public var storage: [Name: Object]

        public init() {
            self.storage = [:]
        }

        public init(_ storage: [Name: Object]) {
            self.storage = storage
        }
    }
}

extension ISO.`32000`.`2`.COS.Dictionary {
    public subscript(key: ISO.`32000`.`2`.COS.Name) -> ISO.`32000`.`2`.COS.Object? {
        get { storage[key] }
        set { storage[key] = newValue }
    }

    public var keys: Swift::Dictionary<ISO.`32000`.`2`.COS.Name, ISO.`32000`.`2`.COS.Object>.Keys {
        storage.keys
    }

    public var values: Swift::Dictionary<ISO.`32000`.`2`.COS.Name, ISO.`32000`.`2`.COS.Object>.Values {
        storage.values
    }

    public var count: Int {
        storage.count
    }

    public var isEmpty: Bool {
        storage.isEmpty
    }

    public var sortedEntries: [(key: ISO.`32000`.`2`.COS.Name, value: ISO.`32000`.`2`.COS.Object)] {
        storage.sorted { $0.key < $1.key }
    }
}

extension ISO.`32000`.`2`.COS.Dictionary: ExpressibleByDictionaryLiteral {
    public init(
        dictionaryLiteral elements: (ISO.`32000`.`2`.COS.Name, ISO.`32000`.`2`.COS.Object)...
    ) {
        self.storage = .init(uniqueKeysWithValues: elements)
    }
}

extension ISO.`32000`.`2`.COS.Dictionary: Binary.Serializable {

    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ dict: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(.ascii.lessThanSign)
        buffer.append(.ascii.lessThanSign)

        for (key, value) in dict.sortedEntries {
            buffer.append(.ascii.space)
            ISO.`32000`.`2`.COS.Name.serialize(key, into: &buffer)
            buffer.append(.ascii.space)
            ISO.`32000`.`2`.COS.Object.serialize(value, into: &buffer)
        }

        buffer.append(.ascii.greaterThanSign)
        buffer.append(.ascii.greaterThanSign)
    }
}
