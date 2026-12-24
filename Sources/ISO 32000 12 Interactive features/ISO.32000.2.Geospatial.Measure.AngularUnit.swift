public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Geospatial.Measure {

    public enum AngularUnit: String, Sendable, Hashable, Codable, CaseIterable {

        case deg = "DEG"

        case grd = "GRD"
    }
}
