public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`9`.`4`.Displacement {

    /// Whether the glyph is shown for the single-byte character code 32, the one code word
    /// spacing applies to (ISO 32000-2, 9.3.3).
    public enum Code: Sendable, Hashable {
        case space
        case other
    }
}
