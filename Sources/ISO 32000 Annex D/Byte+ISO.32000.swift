public import Byte
public import ISO_32000_3_Terms_and_definitions

extension Byte {

    @inlinable
    public var winAnsi: ISO.`32000`.WinAnsiEncoding.Code {
        ISO.`32000`.WinAnsiEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(winAnsi string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.WinAnsiEncoding.self)
    }

    @inlinable
    public init(
        winAnsi string: some StringProtocol,
        fallback: ISO.`32000`.Fallback,
        controls: ISO.`32000`.Controls = .encoded
    ) throws(ISO.`32000`.Unencodable) {
        let encoded = Self.encoded(
            string,
            encoding: ISO.`32000`.WinAnsiEncoding.self,
            withFallback: fallback == .enabled,
            preservingControlChars: controls == .preserved
        )
        guard encoded.unencodable.isEmpty else { throw ISO.`32000`.Unencodable(encoded.unencodable) }
        self = encoded.bytes
    }

    @available(*, deprecated, message: "takes fallback: .enabled or .disabled, and controls: .preserved or .encoded")
    @_disfavoredOverload
    @inlinable
    public init(
        winAnsi string: some StringProtocol,
        withFallback: Bool,
        preservingControlChars: Bool = false
    ) throws(ISO.`32000`.Unencodable) {
        let encoded = Self.encoded(
            string,
            encoding: ISO.`32000`.WinAnsiEncoding.self,
            withFallback: withFallback,
            preservingControlChars: preservingControlChars
        )
        guard encoded.unencodable.isEmpty else { throw ISO.`32000`.Unencodable(encoded.unencodable) }
        self = encoded.bytes
    }
}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(winAnsi bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.WinAnsiEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(winAnsi bytes: Bytes, replacement: ISO.`32000`.Replacement)
    where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.WinAnsiEncoding.self, replacement: replacement)
    }

    @available(*, deprecated, message: "rewrite: String(winAnsi: $0, replacement: $1 ? .enabled : .disabled)")
    @_disfavoredOverload
    @inlinable
    public init<Bytes: Swift::Collection>(winAnsi bytes: Bytes, withReplacement: Bool)
    where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.WinAnsiEncoding.self, withReplacement: withReplacement)
    }
}

extension Byte {

    @inlinable
    public var pdfDoc: ISO.`32000`.PDFDocEncoding.Code {
        ISO.`32000`.PDFDocEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(pdfDoc string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.PDFDocEncoding.self)
    }

}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(pdfDoc bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.PDFDocEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(pdfDoc bytes: Bytes, replacement: ISO.`32000`.Replacement)
    where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.PDFDocEncoding.self, replacement: replacement)
    }

    @available(*, deprecated, message: "rewrite: String(pdfDoc: $0, replacement: $1 ? .enabled : .disabled)")
    @_disfavoredOverload
    @inlinable
    public init<Bytes: Swift::Collection>(pdfDoc bytes: Bytes, withReplacement: Bool)
    where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.PDFDocEncoding.self, withReplacement: withReplacement)
    }
}

extension Byte {

    @inlinable
    public var standard: ISO.`32000`.StandardEncoding.Code {
        ISO.`32000`.StandardEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(standard string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.StandardEncoding.self)
    }

}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(standard bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.StandardEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(standard bytes: Bytes, replacement: ISO.`32000`.Replacement)
    where Bytes.Element == Byte {
        self.init(
            bytes,
            encoding: ISO.`32000`.StandardEncoding.self,
            replacement: replacement
        )
    }

    @available(*, deprecated, message: "rewrite: String(standard: $0, replacement: $1 ? .enabled : .disabled)")
    @_disfavoredOverload
    @inlinable
    public init<Bytes: Swift::Collection>(standard bytes: Bytes, withReplacement: Bool)
    where Bytes.Element == Byte {
        self.init(
            bytes,
            encoding: ISO.`32000`.StandardEncoding.self,
            withReplacement: withReplacement
        )
    }
}

extension Byte {

    @inlinable
    public var macRoman: ISO.`32000`.MacRomanEncoding.Code {
        ISO.`32000`.MacRomanEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(macRoman string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.MacRomanEncoding.self)
    }

}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(macRoman bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.MacRomanEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(macRoman bytes: Bytes, replacement: ISO.`32000`.Replacement)
    where Bytes.Element == Byte {
        self.init(
            bytes,
            encoding: ISO.`32000`.MacRomanEncoding.self,
            replacement: replacement
        )
    }

    @available(*, deprecated, message: "rewrite: String(macRoman: $0, replacement: $1 ? .enabled : .disabled)")
    @_disfavoredOverload
    @inlinable
    public init<Bytes: Swift::Collection>(macRoman bytes: Bytes, withReplacement: Bool)
    where Bytes.Element == Byte {
        self.init(
            bytes,
            encoding: ISO.`32000`.MacRomanEncoding.self,
            withReplacement: withReplacement
        )
    }
}

extension Byte {

    @inlinable
    public var symbol: ISO.`32000`.SymbolEncoding.Code {
        ISO.`32000`.SymbolEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(symbol string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.SymbolEncoding.self)
    }

}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(symbol bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.SymbolEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(symbol bytes: Bytes, replacement: ISO.`32000`.Replacement)
    where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.SymbolEncoding.self, replacement: replacement)
    }

    @available(*, deprecated, message: "rewrite: String(symbol: $0, replacement: $1 ? .enabled : .disabled)")
    @_disfavoredOverload
    @inlinable
    public init<Bytes: Swift::Collection>(symbol bytes: Bytes, withReplacement: Bool)
    where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.SymbolEncoding.self, withReplacement: withReplacement)
    }
}

extension Byte {

    @inlinable
    public var zapfDingbats: ISO.`32000`.ZapfDingbatsEncoding.Code {
        ISO.`32000`.ZapfDingbatsEncoding.Code(self)
    }
}

extension Array where Element == Byte {

    @inlinable
    public init?(zapfDingbats string: some StringProtocol) {
        self.init(string, encoding: ISO.`32000`.ZapfDingbatsEncoding.self)
    }

}

extension String {

    @inlinable
    public init?<Bytes: Swift::Collection>(zapfDingbats bytes: Bytes) where Bytes.Element == Byte {
        self.init(bytes, encoding: ISO.`32000`.ZapfDingbatsEncoding.self)
    }

    @inlinable
    public init<Bytes: Swift::Collection>(zapfDingbats bytes: Bytes, replacement: ISO.`32000`.Replacement)
    where Bytes.Element == Byte {
        self.init(
            bytes,
            encoding: ISO.`32000`.ZapfDingbatsEncoding.self,
            replacement: replacement
        )
    }

    @available(*, deprecated, message: "rewrite: String(zapfDingbats: $0, replacement: $1 ? .enabled : .disabled)")
    @_disfavoredOverload
    @inlinable
    public init<Bytes: Swift::Collection>(zapfDingbats bytes: Bytes, withReplacement: Bool)
    where Bytes.Element == Byte {
        self.init(
            bytes,
            encoding: ISO.`32000`.ZapfDingbatsEncoding.self,
            withReplacement: withReplacement
        )
    }
}
