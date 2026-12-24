public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.WinAnsiEncoding.Code {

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

extension ISO.`32000`.`2`.WinAnsiEncoding.Code.Serializable where Context == Void {

    @inlinable
    public init<Bytes: Swift::Collection>(winAnsi bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        try self.init(winAnsi: bytes, in: ())
    }
}
