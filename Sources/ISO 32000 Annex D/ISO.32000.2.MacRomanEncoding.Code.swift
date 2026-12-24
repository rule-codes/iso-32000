public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.MacRomanEncoding {

    @frozen
    public struct Code: Sendable {
        public let byte: Byte

        @inlinable
        public init(_ byte: Byte) {
            self.byte = byte
        }
    }
}

extension ISO.`32000`.`2`.MacRomanEncoding.Code {

    @inlinable
    public var decoded: Unicode.Scalar? {
        ISO.`32000`.`2`.MacRomanEncoding.decode(byte)
    }

    @inlinable
    public var isDefined: Bool {
        ISO.`32000`.`2`.MacRomanEncoding.decode(byte) != nil
    }
}

extension ISO.`32000`.`2`.MacRomanEncoding.Code {

    public static let currency: Byte = Byte(bitPattern: 0xDB)

    public static let nbsp: Byte = Byte(bitPattern: 0xCA)

    public static let fi: Byte = Byte(bitPattern: 0xDE)

    public static let fl: Byte = Byte(bitPattern: 0xDF)
}

extension ISO.`32000`.`2`.MacRomanEncoding.Code: Swift.Equatable {}
extension ISO.`32000`.`2`.MacRomanEncoding.Code: Swift.Hashable {}
