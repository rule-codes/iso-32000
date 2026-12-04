public import ISO_32000_Shared

extension ISO.`32000`.Geospatial.PointData {

    public enum Name: Sendable, Hashable {

        case lat

        case lon

        case alt

        case custom(String)
    }
}
