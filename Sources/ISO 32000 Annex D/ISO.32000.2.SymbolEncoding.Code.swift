public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.SymbolEncoding {

    @frozen
    public struct Code: Sendable {
        public let byte: Byte

        @inlinable
        public init(_ byte: Byte) {
            self.byte = byte
        }
    }
}

extension ISO.`32000`.`2`.SymbolEncoding.Code {

    @inlinable
    public var decoded: Unicode.Scalar? {
        ISO.`32000`.`2`.SymbolEncoding.decode(byte)
    }

    @inlinable
    public var isDefined: Bool {
        ISO.`32000`.`2`.SymbolEncoding.decode(byte) != nil
    }
}

extension ISO.`32000`.`2`.SymbolEncoding.Code {

    public static let Alpha: Byte = Byte(bitPattern: 0x41)

    public static let Beta: Byte = Byte(bitPattern: 0x42)

    public static let Gamma: Byte = Byte(bitPattern: 0x47)

    public static let Delta: Byte = Byte(bitPattern: 0x44)

    public static let Omega: Byte = Byte(bitPattern: 0x57)

    public static let alpha: Byte = Byte(bitPattern: 0x61)

    public static let beta: Byte = Byte(bitPattern: 0x62)

    public static let gamma: Byte = Byte(bitPattern: 0x67)

    public static let delta: Byte = Byte(bitPattern: 0x64)

    public static let pi: Byte = Byte(bitPattern: 0x70)

    public static let omega: Byte = Byte(bitPattern: 0x77)

    public static let infinity: Byte = Byte(bitPattern: 0xA5)

    public static let plusminus: Byte = Byte(bitPattern: 0xB1)

    public static let multiply: Byte = Byte(bitPattern: 0xB4)

    public static let divide: Byte = Byte(bitPattern: 0xB8)

    public static let notequal: Byte = Byte(bitPattern: 0xB9)

    public static let lessequal: Byte = Byte(bitPattern: 0xA3)

    public static let greaterequal: Byte = Byte(bitPattern: 0xB3)

    public static let intersection: Byte = Byte(bitPattern: 0xC7)

    public static let union: Byte = Byte(bitPattern: 0xC8)

    public static let element: Byte = Byte(bitPattern: 0xCE)

    public static let notelement: Byte = Byte(bitPattern: 0xCF)
}

extension ISO.`32000`.`2`.SymbolEncoding.Code: Swift.Equatable {}
extension ISO.`32000`.`2`.SymbolEncoding.Code: Swift.Hashable {}
