public import Binary
import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Standard_Library_Extensions

extension ISO.`32000`.`14`.`8`.`4`.`8`.`3` {

    public struct TH: Sendable, Hashable {

        public var row: TH.Row

        public var col: TH.Col

        public var headers: [String]

        public var scope: TH.Scope?

        public var short: String?

        public init(
            row: TH.Row = Row(),
            col: TH.Col = Col(),
            headers: [String] = [],
            scope: TH.Scope? = nil,
            short: String? = nil
        ) {
            self.row = row
            self.col = col
            self.headers = headers
            self.scope = scope
            self.short = short
        }
    }
}

extension ISO.`32000`.`14`.`8`.`4`.`8`.`3`.TH: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ th: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        var dict: ISO.`32000`.`7`.`3`.COS.Dictionary = [
            .s: .name(.th)
        ]
        if th.row.span != 1 {
            dict[.rowSpan] = .integer(Int64(th.row.span))
        }
        if th.col.span != 1 {
            dict[.colSpan] = .integer(Int64(th.col.span))
        }
        if !th.headers.isEmpty {
            dict[.headers] = .array(
                th.headers.map { .string(ISO.`32000`.`7`.`3`.COS.StringValue($0)) }
            )
        }
        if let scope = th.scope {
            dict[.scope] = .name(scope.name)
        }
        if let short = th.short {
            dict[.short] = .string(ISO.`32000`.`7`.`3`.COS.StringValue(short))
        }
        ISO.`32000`.`7`.`3`.COS.Dictionary.serialize(dict, into: &buffer)
    }
}
