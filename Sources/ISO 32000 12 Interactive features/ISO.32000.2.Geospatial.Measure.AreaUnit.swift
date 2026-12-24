public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Geospatial.Measure {

    public enum AreaUnit: String, Sendable, Hashable, Codable, CaseIterable {

        case sqm = "SQM"

        case ha = "HA"

        case sqkm = "SQKM"

        case sqft = "SQFT"

        case acre = "A"

        case sqmi = "SQMI"
    }
}
