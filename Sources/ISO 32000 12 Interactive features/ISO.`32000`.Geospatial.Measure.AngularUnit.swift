public import ISO_32000_Shared

extension ISO.`32000`.Geospatial.Measure {

    public enum AngularUnit: String, Sendable, Hashable, Codable, CaseIterable {

        case deg = "DEG"

        case grd = "GRD"
    }
}
