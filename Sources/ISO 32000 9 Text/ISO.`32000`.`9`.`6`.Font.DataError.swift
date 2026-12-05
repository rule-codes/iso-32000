import Byte
public import ISO_14496_22
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
import Ownership

extension ISO.`32000`.`9`.`6`.Font {

    public enum DataError: Swift::Error, Sendable {

        case parsing(ISO.`14496`.`22`.FontFile.ParsingError)

        case name(ISO.`32000`.`7`.`3`.COS.Name.Error)
    }
}
