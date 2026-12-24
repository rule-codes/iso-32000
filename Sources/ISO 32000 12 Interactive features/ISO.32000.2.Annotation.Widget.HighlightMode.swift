import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Annotation.Widget {

    public enum HighlightMode: String, Sendable, Hashable, Codable, CaseIterable {

        case none = "N"

        case invert = "I"

        case outline = "O"

        case push = "P"

        case toggle = "T"
    }
}
