public import Byte
public import ISO_32000_3_Terms_and_definitions

extension Byte {

    @inlinable
    public var winAnsi: ISO.`32000`.`2`.WinAnsiEncoding.Code {
        ISO.`32000`.`2`.WinAnsiEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(winAnsi string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.`2`.WinAnsiEncoding.self)
    }

    @inlinable
    public init(
        winAnsi string: some StringProtocol,
        controls: ISO.`32000`.`2`.Controls
    ) throws(ISO.`32000`.`2`.Unencodable) {
        let encoded = Self.encoded(
            string,
            encoding: ISO.`32000`.`2`.WinAnsiEncoding.self,
            preservingControlChars: controls == .preserved
        )
        guard encoded.unencodable.isEmpty else { throw ISO.`32000`.`2`.Unencodable(encoded.unencodable) }
        self = encoded.bytes
    }
}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(winAnsi bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.`2`.WinAnsiEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(winAnsi bytes: Bytes, replacement: ISO.`32000`.`2`.Replacement)
    where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.`2`.WinAnsiEncoding.self, replacement: replacement)
    }

}

extension Byte {

    @inlinable
    public var pdfDoc: ISO.`32000`.`2`.PDFDocEncoding.Code {
        ISO.`32000`.`2`.PDFDocEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(pdfDoc string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.`2`.PDFDocEncoding.self)
    }

}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(pdfDoc bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.`2`.PDFDocEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(pdfDoc bytes: Bytes, replacement: ISO.`32000`.`2`.Replacement)
    where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.`2`.PDFDocEncoding.self, replacement: replacement)
    }

}

extension Byte {

    @inlinable
    public var standard: ISO.`32000`.`2`.StandardEncoding.Code {
        ISO.`32000`.`2`.StandardEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(standard string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.`2`.StandardEncoding.self)
    }

}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(standard bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.`2`.StandardEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(standard bytes: Bytes, replacement: ISO.`32000`.`2`.Replacement)
    where Bytes.Element == Byte {
        self.init(
            bytes,
            encoding: ISO.`32000`.`2`.StandardEncoding.self,
            replacement: replacement
        )
    }

}

extension Byte {

    @inlinable
    public var macRoman: ISO.`32000`.`2`.MacRomanEncoding.Code {
        ISO.`32000`.`2`.MacRomanEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(macRoman string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.`2`.MacRomanEncoding.self)
    }

}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(macRoman bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.`2`.MacRomanEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(macRoman bytes: Bytes, replacement: ISO.`32000`.`2`.Replacement)
    where Bytes.Element == Byte {
        self.init(
            bytes,
            encoding: ISO.`32000`.`2`.MacRomanEncoding.self,
            replacement: replacement
        )
    }

}

extension Byte {

    @inlinable
    public var symbol: ISO.`32000`.`2`.SymbolEncoding.Code {
        ISO.`32000`.`2`.SymbolEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(symbol string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.`2`.SymbolEncoding.self)
    }

}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(symbol bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.`2`.SymbolEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(symbol bytes: Bytes, replacement: ISO.`32000`.`2`.Replacement)
    where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.`2`.SymbolEncoding.self, replacement: replacement)
    }

}

extension Byte {

    @inlinable
    public var zapfDingbats: ISO.`32000`.`2`.ZapfDingbatsEncoding.Code {
        ISO.`32000`.`2`.ZapfDingbatsEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(zapfDingbats string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.`2`.ZapfDingbatsEncoding.self)
    }

}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(zapfDingbats bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.`2`.ZapfDingbatsEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(zapfDingbats bytes: Bytes, replacement: ISO.`32000`.`2`.Replacement)
    where Bytes.Element == Byte {
        self.init(
            bytes,
            encoding: ISO.`32000`.`2`.ZapfDingbatsEncoding.self,
            replacement: replacement
        )
    }

}
