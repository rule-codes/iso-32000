import Byte
public import ISO_14496_22
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
import Ownership

extension ISO.`32000`.`2`.Font {

    public enum DataError: Swift::Error, Sendable {

        case parsing(ISO.`14496-22`.FontFile.ParsingError)

        case name(ISO.`32000`.`2`.COS.Name.Error)
    }
}

extension ISO.`32000`.`2`.Font.DataError: Swift.Equatable {}
extension ISO.`32000`.`2`.Font.DataError: Swift.Hashable {}
