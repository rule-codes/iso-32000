public import Binary
import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Standard_Library_Extensions

extension ISO.`32000`.`14`.`8`.`4`.`8`.`3` {

    public struct TFoot: Sendable, Hashable {
        public init() {}
    }
}

extension ISO.`32000`.`14`.`8`.`4`.`8`.`3`.TFoot: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ tfoot: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        let dict: ISO.`32000`.`7`.`3`.COS.Dictionary = [
            .s: .name(.tfoot)
        ]
        ISO.`32000`.`7`.`3`.COS.Dictionary.serialize(dict, into: &buffer)
    }
}
