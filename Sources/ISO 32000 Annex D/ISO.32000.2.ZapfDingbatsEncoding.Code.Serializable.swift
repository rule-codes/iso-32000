public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.ZapfDingbatsEncoding.Code {

    public protocol Serializable: Sendable {
        associatedtype Error: Swift::Error
        associatedtype Context: Sendable = Void

        init<Bytes: Swift::Collection>(
            zapfDingbats bytes: Bytes,
            in context: Context
        ) throws(Error) where Bytes.Element == Byte

        static func serialize<Buffer: RangeReplaceableCollection>(
            zapfDingbats serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte
    }
}

extension ISO.`32000`.`2`.ZapfDingbatsEncoding.Code.Serializable where Context == Void {
    @inlinable
    public init<Bytes: Swift::Collection>(zapfDingbats bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        try self.init(zapfDingbats: bytes, in: ())
    }
}
