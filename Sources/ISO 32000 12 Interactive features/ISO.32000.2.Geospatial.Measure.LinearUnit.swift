public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Geospatial.Measure {

    public enum LinearUnit: String, Sendable, Hashable, Codable, CaseIterable {

        case m = "M"

        case km = "KM"

        case ft = "FT"

        case usFoot = "USFT"

        case mile = "MI"

        case nauticalMile = "NM"
    }
}
