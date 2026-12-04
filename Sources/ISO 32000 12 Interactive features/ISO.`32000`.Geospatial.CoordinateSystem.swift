public import ISO_32000_Shared

extension ISO.`32000`.Geospatial {

    public enum CoordinateSystem: Sendable, Hashable {

        case geographic(Geographic)

        case projected(Projected)
    }
}
