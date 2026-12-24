public import Byte
public import ISO
public import ISO_32000

extension Swift.Array where Element == Byte {

    public init(_ document: ISO.`32000`.`2`.Document) throws(ISO.`32000`.`2`.Writer.Error) {
        var writer = ISO.`32000`.`2`.Writer()
        self = try writer.write(document)
    }
}
