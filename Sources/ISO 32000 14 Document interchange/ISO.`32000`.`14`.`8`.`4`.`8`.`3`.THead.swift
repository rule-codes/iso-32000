public import Binary
import Byte
import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions
import Standard_Library_Extensions

extension ISO.`32000`.`14`.`8`.`4`.`8`.`3` {

    public struct THead: Sendable, Hashable {
        public init() {}
    }
}

extension ISO.`32000`.`14`.`8`.`4`.`8`.`3`.THead: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ thead: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        let dict: ISO.`32000`.`7`.`3`.COS.Dictionary = [
            .s: .name(.thead)
        ]
        ISO.`32000`.`7`.`3`.COS.Dictionary.serialize(dict, into: &buffer)
    }
}
