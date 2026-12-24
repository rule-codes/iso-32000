public import Byte
public import ISO_32000_3_Terms_and_definitions

extension Swift::Collection where Element == Byte {

    @inlinable
    public var winAnsi: ISO.`32000`.`2`.WinAnsi<Self> { .init(self) }
}

extension Swift::Collection where Element == Byte {

    @inlinable
    public var pdfDoc: ISO.`32000`.`2`.PDFDoc<Self> { .init(self) }
}

extension Swift::Collection where Element == Byte {

    @inlinable
    public var standard: ISO.`32000`.`2`.Standard<Self> { .init(self) }
}

extension Swift::Collection where Element == Byte {

    @inlinable
    public var macRoman: ISO.`32000`.`2`.MacRoman<Self> { .init(self) }
}

extension Swift::Collection where Element == Byte {

    @inlinable
    public var macExpert: ISO.`32000`.`2`.MacExpert<Self> { .init(self) }
}

extension Swift::Collection where Element == Byte {

    @inlinable
    public var symbol: ISO.`32000`.`2`.Symbol<Self> { .init(self) }
}

extension Swift::Collection where Element == Byte {

    @inlinable
    public var zapfDingbats: ISO.`32000`.`2`.ZapfDingbats<Self> { .init(self) }
}
