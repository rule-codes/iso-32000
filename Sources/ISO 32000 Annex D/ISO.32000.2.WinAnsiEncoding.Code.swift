public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.WinAnsiEncoding {

    @frozen
    public struct Code: Sendable {
        public let byte: Byte

        @inlinable
        public init(_ byte: Byte) {
            self.byte = byte
        }
    }
}

extension ISO.`32000`.`2`.WinAnsiEncoding.Code {

    @inlinable
    public var decoded: Unicode.Scalar? {
        ISO.`32000`.`2`.WinAnsiEncoding.decode(byte)
    }

    @inlinable
    public var isDefined: Bool {
        ISO.`32000`.`2`.WinAnsiEncoding.decode(byte) != nil
    }
}

extension ISO.`32000`.`2`.WinAnsiEncoding.Code {

    public static let euro: Byte = Byte(bitPattern: 0x80)

    public static let quotesinglbase: Byte = Byte(bitPattern: 0x82)

    public static let florin: Byte = Byte(bitPattern: 0x83)

    public static let quotedblbase: Byte = Byte(bitPattern: 0x84)

    public static let ellipsis: Byte = Byte(bitPattern: 0x85)

    public static let dagger: Byte = Byte(bitPattern: 0x86)

    public static let daggerdbl: Byte = Byte(bitPattern: 0x87)

    public static let circumflex: Byte = Byte(bitPattern: 0x88)

    public static let perthousand: Byte = Byte(bitPattern: 0x89)

    public static let Scaron: Byte = Byte(bitPattern: 0x8A)

    public static let guilsinglleft: Byte = Byte(bitPattern: 0x8B)

    public static let OE: Byte = Byte(bitPattern: 0x8C)

    public static let Zcaron: Byte = Byte(bitPattern: 0x8E)

    public static let quoteleft: Byte = Byte(bitPattern: 0x91)

    public static let quoteright: Byte = Byte(bitPattern: 0x92)

    public static let quotedblleft: Byte = Byte(bitPattern: 0x93)

    public static let quotedblright: Byte = Byte(bitPattern: 0x94)

    public static let bullet: Byte = Byte(bitPattern: 0x95)

    public static let endash: Byte = Byte(bitPattern: 0x96)

    public static let emdash: Byte = Byte(bitPattern: 0x97)

    public static let tilde: Byte = Byte(bitPattern: 0x98)

    public static let trademark: Byte = Byte(bitPattern: 0x99)

    public static let scaron: Byte = Byte(bitPattern: 0x9A)

    public static let guilsinglright: Byte = Byte(bitPattern: 0x9B)

    public static let oe: Byte = Byte(bitPattern: 0x9C)

    public static let zcaron: Byte = Byte(bitPattern: 0x9E)

    public static let Ydieresis: Byte = Byte(bitPattern: 0x9F)

    public static let nbsp: Byte = Byte(bitPattern: 0xA0)

    public static let exclamdown: Byte = Byte(bitPattern: 0xA1)

    public static let cent: Byte = Byte(bitPattern: 0xA2)

    public static let sterling: Byte = Byte(bitPattern: 0xA3)

    public static let currency: Byte = Byte(bitPattern: 0xA4)

    public static let yen: Byte = Byte(bitPattern: 0xA5)

    public static let section: Byte = Byte(bitPattern: 0xA7)

    public static let copyright: Byte = Byte(bitPattern: 0xA9)

    public static let guillemotleft: Byte = Byte(bitPattern: 0xAB)

    public static let registered: Byte = Byte(bitPattern: 0xAE)

    public static let degree: Byte = Byte(bitPattern: 0xB0)

    public static let plusminus: Byte = Byte(bitPattern: 0xB1)

    public static let paragraph: Byte = Byte(bitPattern: 0xB6)

    public static let periodcentered: Byte = Byte(bitPattern: 0xB7)

    public static let guillemotright: Byte = Byte(bitPattern: 0xBB)

    public static let onequarter: Byte = Byte(bitPattern: 0xBC)

    public static let onehalf: Byte = Byte(bitPattern: 0xBD)

    public static let threequarters: Byte = Byte(bitPattern: 0xBE)

    public static let questiondown: Byte = Byte(bitPattern: 0xBF)

    public static let multiply: Byte = Byte(bitPattern: 0xD7)

    public static let divide: Byte = Byte(bitPattern: 0xF7)
}

extension ISO.`32000`.`2`.WinAnsiEncoding.Code: Swift.Equatable {}
extension ISO.`32000`.`2`.WinAnsiEncoding.Code: Swift.Hashable {}
