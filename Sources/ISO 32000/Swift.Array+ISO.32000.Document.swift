public import Byte

extension Swift.Array where Element == Byte {

    public init(_ document: ISO.`32000`.Document) throws(ISO.`32000`.Writer.Error) {
        var writer = ISO.`32000`.Writer()
        self = try writer.write(document)
    }
}
