public import ASCII
public import Binary
public import Formatter
import IEEE_754
import ISO_32000_Annex_D
public import ISO_32000_Shared
import Standard_Library_Extensions

extension ISO.`32000`.`7`.`3`.`5`.Name {

    public enum Error: Swift::Error, Sendable, Equatable {
        case empty
        case tooLong(_ byteCount: Int)
        case containsNullByte
        case containsWhitespace
    }
}

extension ISO.`32000`.`7`.`3`.`5`.Name.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "Name cannot be empty"

        case .tooLong(let count):
            return
                "Name too long: \(count) bytes (max \(ISO.`32000`.`7`.`3`.`5`.Name.Limits.maxLength))"

        case .containsNullByte:
            return "Name cannot contain null bytes"

        case .containsWhitespace:
            return "Name cannot contain whitespace"
        }
    }
}
