public import ASCII
public import Binary
import Formatter
import IEEE_754
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
import Standard_Library_Extensions

extension ISO.`32000`.`7`.`3`.COS {

    public enum Object: Sendable, Hashable {

        case null

        case boolean(Bool)

        case integer(Int64)

        case real(Double)

        case name(Name)

        case string(StringValue)

        case array([Object])

        case dictionary(Dictionary)

        case stream(Stream)

        case reference(IndirectReference)
    }
}

extension ISO.`32000`.`7`.`3`.COS.Object {

    @available(*, deprecated, message: "rewrite: .integer(Int64($0))")
    @_disfavoredOverload
    public static func integer(_ value: some BinaryInteger) -> Self {
        .integer(Int64(clamping: value))
    }

    public static func name(_ value: String) -> Self? {
        let name: ISO.`32000`.`7`.`3`.COS.Name
        do throws(ISO.`32000`.`7`.`3`.COS.Name.Error) {
            name = try ISO.`32000`.`7`.`3`.COS.Name(value)
        } catch {
            return nil
        }
        return .name(name)
    }

    public static func string(_ value: String) -> Self {
        .string(ISO.`32000`.`7`.`3`.COS.StringValue(value))
    }
}

extension ISO.`32000`.`7`.`3`.COS.Object: ExpressibleByBooleanLiteral {
    public init(booleanLiteral value: Bool) {
        self = .boolean(value)
    }
}

extension ISO.`32000`.`7`.`3`.COS.Object: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int64) {
        self = .integer(value)
    }
}

extension ISO.`32000`.`7`.`3`.COS.Object: ExpressibleByFloatLiteral {
    public init(floatLiteral value: Double) {
        self = .real(value)
    }
}

extension ISO.`32000`.`7`.`3`.COS.Object: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: ISO.`32000`.`7`.`3`.COS.Object...) {
        self = .array(elements)
    }
}

extension ISO.`32000`.`7`.`3`.COS.Object: Binary.Serializable {

    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ object: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        ISO.`32000`.`7`.`3`.COS.serialize(object, into: &buffer)
    }
}
