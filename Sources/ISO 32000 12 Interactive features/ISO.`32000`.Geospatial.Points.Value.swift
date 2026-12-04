public import ISO_32000_Shared

extension ISO.`32000`.Geospatial.Points {

    public enum Value: Sendable, Hashable {
        case number(Double)
        case string(String)
    }
}
