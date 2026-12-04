public import Byte
import ISO_32000_Shared

extension Byte.Symbol {

    public protocol Serializable: Sendable {
        associatedtype Error: Swift::Error
        associatedtype Context: Sendable = Void

        init<Bytes: Swift::Collection>(
            symbol bytes: Bytes,
            in context: Context
        ) throws(Error) where Bytes.Element == Byte

        static func serialize<Buffer: RangeReplaceableCollection>(
            symbol serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte
    }
}

extension Byte.Symbol.Serializable where Context == Void {
    @inlinable
    public init<Bytes: Swift::Collection>(symbol bytes: Bytes) throws(Error) where Bytes.Element == Byte {
        try self.init(symbol: bytes, in: ())
    }
}
