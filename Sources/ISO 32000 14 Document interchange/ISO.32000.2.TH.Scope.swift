import Binary
import Byte
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
import Standard_Library_Extensions

extension ISO.`32000`.`2`.TH {

    public enum Scope: String, Sendable, Codable, Hashable, CaseIterable {
        case row = "Row"
        case column = "Column"
        case both = "Both"
    }
}

extension ISO.`32000`.`2`.TH.Scope {

    public var name: ISO.`32000`.`2`.COS.Name {
        switch self {
        case .row: return .row
        case .column: return .column
        case .both: return .both
        }
    }
}
