public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`9`.`6`.Font {

    /// Whether every glyph of the font has the same width (ISO 32000-2, Table 121, the flag
    /// FixedPitch).
    public enum Pitch: Sendable, Hashable {
        case fixed
        case variable
    }
}
