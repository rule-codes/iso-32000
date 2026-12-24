public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.ZapfDingbatsEncoding {

    @frozen
    public struct Code: Sendable {
        public let byte: Byte

        @inlinable
        public init(_ byte: Byte) {
            self.byte = byte
        }
    }
}

extension ISO.`32000`.`2`.ZapfDingbatsEncoding.Code {

    @inlinable
    public var decoded: Unicode.Scalar? {
        ISO.`32000`.`2`.ZapfDingbatsEncoding.decode(byte)
    }

    @inlinable
    public var isDefined: Bool {
        ISO.`32000`.`2`.ZapfDingbatsEncoding.decode(byte) != nil
    }
}

extension ISO.`32000`.`2`.ZapfDingbatsEncoding.Code {

    public static let scissors: Byte = Byte(bitPattern: 0x21)

    public static let writingHand: Byte = Byte(bitPattern: 0x2D)

    public static let checkmark: Byte = Byte(bitPattern: 0x33)

    public static let ballotX: Byte = Byte(bitPattern: 0x37)

    public static let blackStar: Byte = Byte(bitPattern: 0x48)

    public static let whiteStar: Byte = Byte(bitPattern: 0x49)

    public static let club: Byte = Byte(bitPattern: 0xA8)

    public static let diamond: Byte = Byte(bitPattern: 0xA9)

    public static let heart: Byte = Byte(bitPattern: 0xAA)

    public static let spade: Byte = Byte(bitPattern: 0xAB)

    public static let arrowRight: Byte = Byte(bitPattern: 0xD5)
}

extension ISO.`32000`.`2`.ZapfDingbatsEncoding.Code: Swift.Equatable {}
extension ISO.`32000`.`2`.ZapfDingbatsEncoding.Code: Swift.Hashable {}
