import Byte
public import ISO_14496_22
import ISO_32000_7_Syntax
public import ISO_32000_3_Terms_and_definitions
import Ownership

extension ISO.`32000`.`9`.`6`.Embedded {

    public enum SubsettingError: Swift::Error, Sendable {

        case subset(ISO.`14496`.`22`.FontSubsetter.SubsetError)

        case parsing(ISO.`14496`.`22`.FontFile.ParsingError)
    }
}
