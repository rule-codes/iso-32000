public import Binary
import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Standard_Library_Extensions

extension ISO.`32000`.`14`.`8`.`4`.`8`.`3` {

    public struct TD: Sendable, Hashable {

        public var row: Row

        public var col: Col

        public var headers: [String]

        public init(
            row: Row = Row(),
            col: Col = Col(),
            headers: [String] = []
        ) {
            self.row = row
            self.col = col
            self.headers = headers
        }
    }
}

extension ISO.`32000`.`14`.`8`.`4`.`8`.`3`.TD: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ td: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        var dict: ISO.`32000`.`7`.`3`.COS.Dictionary = [
            .s: .name(.td)
        ]
        if td.row.span != 1 {
            dict[.rowSpan] = .integer(Int64(td.row.span))
        }
        if td.col.span != 1 {
            dict[.colSpan] = .integer(Int64(td.col.span))
        }
        if !td.headers.isEmpty {
            dict[.headers] = .array(
                td.headers.map { .string(ISO.`32000`.`7`.`3`.COS.StringValue($0)) }
            )
        }
        ISO.`32000`.`7`.`3`.COS.Dictionary.serialize(dict, into: &buffer)
    }
}
