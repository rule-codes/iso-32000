public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.PDFDocEncoding {

    @frozen
    public struct Code: Sendable {
        public let byte: Byte

        @inlinable
        public init(_ byte: Byte) {
            self.byte = byte
        }
    }
}

extension ISO.`32000`.`2`.PDFDocEncoding.Code {

    @inlinable
    public var decoded: Unicode.Scalar? {
        ISO.`32000`.`2`.PDFDocEncoding.decode(byte)
    }

    @inlinable
    public var isDefined: Bool {
        ISO.`32000`.`2`.PDFDocEncoding.decode(byte) != nil
    }
}

extension ISO.`32000`.`2`.PDFDocEncoding.Code {

    public static let breve: Byte = Byte(bitPattern: 0x18)

    public static let caron: Byte = Byte(bitPattern: 0x19)

    public static let circumflex: Byte = Byte(bitPattern: 0x1A)

    public static let dotaccent: Byte = Byte(bitPattern: 0x1B)

    public static let hungarumlaut: Byte = Byte(bitPattern: 0x1C)

    public static let ogonek: Byte = Byte(bitPattern: 0x1D)

    public static let ring: Byte = Byte(bitPattern: 0x1E)

    public static let tilde: Byte = Byte(bitPattern: 0x1F)

    public static let bullet: Byte = Byte(bitPattern: 0x80)

    public static let dagger: Byte = Byte(bitPattern: 0x81)

    public static let daggerdbl: Byte = Byte(bitPattern: 0x82)

    public static let ellipsis: Byte = Byte(bitPattern: 0x83)

    public static let emdash: Byte = Byte(bitPattern: 0x84)

    public static let endash: Byte = Byte(bitPattern: 0x85)

    public static let florin: Byte = Byte(bitPattern: 0x86)

    public static let fraction: Byte = Byte(bitPattern: 0x87)

    public static let guilsinglleft: Byte = Byte(bitPattern: 0x88)

    public static let guilsinglright: Byte = Byte(bitPattern: 0x89)

    public static let minus: Byte = Byte(bitPattern: 0x8A)

    public static let perthousand: Byte = Byte(bitPattern: 0x8B)

    public static let quotesinglbase: Byte = Byte(bitPattern: 0x91)

    public static let quotedblbase: Byte = Byte(bitPattern: 0x8C)

    public static let quotedblleft: Byte = Byte(bitPattern: 0x8D)

    public static let quotedblright: Byte = Byte(bitPattern: 0x8E)

    public static let quoteleft: Byte = Byte(bitPattern: 0x8F)

    public static let quoteright: Byte = Byte(bitPattern: 0x90)

    public static let trademark: Byte = Byte(bitPattern: 0x92)

    public static let fi: Byte = Byte(bitPattern: 0x93)

    public static let fl: Byte = Byte(bitPattern: 0x94)

    public static let OE: Byte = Byte(bitPattern: 0x96)

    public static let Scaron: Byte = Byte(bitPattern: 0x97)

    public static let Ydieresis: Byte = Byte(bitPattern: 0x98)

    public static let oe: Byte = Byte(bitPattern: 0x9C)

    public static let scaron: Byte = Byte(bitPattern: 0x9D)

    public static let euro: Byte = Byte(bitPattern: 0xA0)
}

extension ISO.`32000`.`2`.PDFDocEncoding.Code: Swift.Equatable {}
extension ISO.`32000`.`2`.PDFDocEncoding.Code: Swift.Hashable {}
