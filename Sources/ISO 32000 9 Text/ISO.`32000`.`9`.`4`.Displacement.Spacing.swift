public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`9`.`4`.Displacement {

    /// Whether word spacing (Tw) is added to the glyph's displacement. ISO 32000-2, 9.3.3,
    /// applies it to the single-byte character code 32 and to no other code.
    public enum Spacing: Sendable, Hashable {
        case applied
        case omitted
    }
}
