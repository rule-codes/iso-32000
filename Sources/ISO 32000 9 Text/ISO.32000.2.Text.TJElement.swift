public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Text {

    public enum TJElement: Sendable {

        case string([Byte])

        case adjustment(Double)
    }
}

extension ISO.`32000`.`2`.Text.TJElement: Swift.Equatable {}
extension ISO.`32000`.`2`.Text.TJElement: Swift.Hashable {}
