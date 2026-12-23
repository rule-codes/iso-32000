public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`12`.`2` {

    public enum Direction: String, Sendable, Hashable, Codable, CaseIterable {

        case leftToRight = "L2R"

        case rightToLeft = "R2L"
    }
}
