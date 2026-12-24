public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Geospatial.Points {

    public enum Value: Sendable, Hashable {
        case number(Double)
        case string(String)
    }
}
