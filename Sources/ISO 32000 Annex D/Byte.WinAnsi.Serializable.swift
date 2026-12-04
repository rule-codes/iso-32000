public import Byte
import ISO_32000_Shared

extension Byte.WinAnsi {

    public protocol Serializable: Sendable {

        associatedtype Error: Swift::Error

        associatedtype Context: Sendable = Void

        init<Bytes: Swift::Collection>(
            winAnsi bytes: Bytes,
            in context: Context
        ) throws(Error) where Bytes.Element == Byte

        static func serialize<Buffer: RangeReplaceableCollection>(
            winAnsi serializable: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte
    }
}

extension Byte.WinAnsi.Serializable where Context == Void {

    @inlinable
    public init<Bytes: Swift::Collection>(winAnsi bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        try self.init(winAnsi: bytes, in: ())
    }
}
