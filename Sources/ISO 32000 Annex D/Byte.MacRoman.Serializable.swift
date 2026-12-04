public import Byte
import ISO_32000_Shared

extension Byte.MacRoman {

    public protocol Serializable: Sendable {
        associatedtype Error: Swift::Error
        associatedtype Context: Sendable = Void

        init<Bytes: Swift::Collection>(
            macRoman bytes: Bytes,
            in context: Context
        ) throws(Error) where Bytes.Element == Byte

        static func serialize<Buffer: RangeReplaceableCollection>(
            macRoman serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte
    }
}

extension Byte.MacRoman.Serializable where Context == Void {
    @inlinable
    public init<Bytes: Swift::Collection>(macRoman bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        try self.init(macRoman: bytes, in: ())
    }
}
