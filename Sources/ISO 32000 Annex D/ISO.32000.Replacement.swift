public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000` {

    /// Whether a decoder writes U+FFFD for a byte its encoding does not define, or leaves the
    /// byte out.
    public enum Replacement: Sendable, Hashable {
        case enabled
        case disabled
    }
}
