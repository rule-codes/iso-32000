public import Binary
import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Standard_Library_Extensions

extension ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.StandardStructureTypes.OtherStructureTypes.CaptionStructureType {

    public struct Caption: Sendable, Hashable {
        public init() {}
    }
}

extension ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.StandardStructureTypes.OtherStructureTypes.CaptionStructureType.Caption: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ caption: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        let dict: ISO.`32000`.`2`.COS.Dictionary = [
            .s: .name(.caption)
        ]
        ISO.`32000`.`2`.COS.Dictionary.serialize(dict, into: &buffer)
    }
}
