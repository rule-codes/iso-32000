public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.StandardEncoding {

    @frozen
    public struct Code: Sendable {
        public let byte: Byte

        @inlinable
        public init(_ byte: Byte) {
            self.byte = byte
        }
    }
}

extension ISO.`32000`.`2`.StandardEncoding.Code {

    @inlinable
    public var decoded: Unicode.Scalar? {
        ISO.`32000`.`2`.StandardEncoding.decode(byte)
    }

    @inlinable
    public var isDefined: Bool {
        ISO.`32000`.`2`.StandardEncoding.decode(byte) != nil
    }
}

extension ISO.`32000`.`2`.StandardEncoding.Code {

    public static let quoteright: Byte = Byte(bitPattern: 0x27)

    public static let quoteleft: Byte = Byte(bitPattern: 0x60)

    public static let fi: Byte = Byte(bitPattern: 0xAE)

    public static let fl: Byte = Byte(bitPattern: 0xAF)

    public static let fraction: Byte = Byte(bitPattern: 0xA4)

    public static let emdash: Byte = Byte(bitPattern: 0xD0)

    public static let endash: Byte = Byte(bitPattern: 0xB1)
}

extension ISO.`32000`.`2`.StandardEncoding.Code: Swift.Equatable {}
extension ISO.`32000`.`2`.StandardEncoding.Code: Swift.Hashable {}
