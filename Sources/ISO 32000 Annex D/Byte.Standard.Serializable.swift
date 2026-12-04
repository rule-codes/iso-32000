public import Byte
import ISO_32000_Shared

extension Byte.Standard {

    public protocol Serializable: Sendable {
        associatedtype Error: Swift::Error
        associatedtype Context: Sendable = Void

        init<Bytes: Swift::Collection>(
            standard bytes: Bytes,
            in context: Context
        ) throws(Error) where Bytes.Element == Byte

        static func serialize<Buffer: RangeReplaceableCollection>(
            standard serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte
    }
}

extension Byte.Standard.Serializable where Context == Void {
    @inlinable
    public init<Bytes: Swift::Collection>(
        standard bytes: Bytes
    ) throws(Error) where Bytes.Element == Byte {
        try self.init(standard: bytes, in: ())
    }
}
