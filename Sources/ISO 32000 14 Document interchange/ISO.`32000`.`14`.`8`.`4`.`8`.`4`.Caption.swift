public import Binary
import Byte
import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions
import Standard_Library_Extensions

extension ISO.`32000`.`14`.`8`.`4`.`8`.`4` {

    public struct Caption: Sendable, Hashable {
        public init() {}
    }
}

extension ISO.`32000`.`14`.`8`.`4`.`8`.`4`.Caption: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ caption: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        let dict: ISO.`32000`.`7`.`3`.COS.Dictionary = [
            .s: .name(.caption)
        ]
        ISO.`32000`.`7`.`3`.COS.Dictionary.serialize(dict, into: &buffer)
    }
}
