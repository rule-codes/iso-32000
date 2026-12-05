public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000` {

    /// What an encoder does with a control character below U+0020: write its value as a byte
    /// as it is, or encode it as any other character.
    public enum Controls: Sendable, Hashable {
        case preserved
        case encoded
    }
}
