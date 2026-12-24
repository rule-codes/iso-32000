public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Geospatial {

    public enum CoordinateSystem: Sendable, Hashable {

        case geographic(Geographic)

        case projected(Projected)
    }
}
