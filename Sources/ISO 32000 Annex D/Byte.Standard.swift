public import Byte
public import ISO_32000_Shared

extension Byte {

    @frozen
    public struct Standard: Sendable {
        public let byte: Byte

        @inlinable
        public init(_ byte: Byte) {
            self.byte = byte
        }
    }
}

extension Byte.Standard {

    @inlinable
    public var decoded: Unicode.Scalar? {
        ISO.`32000`.StandardEncoding.decode(byte)
    }

    @inlinable
    public var isDefined: Bool {
        ISO.`32000`.StandardEncoding.decode(byte) != nil
    }
}

extension Byte.Standard {

    public static let quoteright: Byte = Byte(bitPattern: 0x27)

    public static let quoteleft: Byte = Byte(bitPattern: 0x60)

    public static let fi: Byte = Byte(bitPattern: 0xAE)

    public static let fl: Byte = Byte(bitPattern: 0xAF)

    public static let fraction: Byte = Byte(bitPattern: 0xA4)

    public static let emdash: Byte = Byte(bitPattern: 0xD0)

    public static let endash: Byte = Byte(bitPattern: 0xB1)
}
