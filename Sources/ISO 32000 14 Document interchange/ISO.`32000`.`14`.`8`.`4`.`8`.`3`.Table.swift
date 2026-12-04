public import Binary
import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Standard_Library_Extensions

extension ISO.`32000`.`14`.`8`.`4`.`8`.`3` {

    public struct Table: Sendable, Hashable {

        public var summary: String?

        public init(summary: String? = nil) {
            self.summary = summary
        }
    }
}

extension ISO.`32000`.`14`.`8`.`4`.`8`.`3`.Table: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ table: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        var dict: ISO.`32000`.`7`.`3`.COS.Dictionary = [
            .s: .name(.table)
        ]
        if let summary = table.summary {
            dict[.summary] = .string(ISO.`32000`.`7`.`3`.COS.StringValue(summary))
        }
        ISO.`32000`.`7`.`3`.COS.Dictionary.serialize(dict, into: &buffer)
    }
}
