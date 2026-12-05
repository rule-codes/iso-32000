public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`9`.`4` {

    public enum TJElement: Sendable {

        case string([Byte])

        case adjustment(Double)
    }
}
