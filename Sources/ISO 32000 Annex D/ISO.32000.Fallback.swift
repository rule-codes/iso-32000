public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000` {

    /// Whether an encoder writes the fallback bytes of ``ISO_32000/unicodeFallbackMap`` for a
    /// character its encoding cannot hold.
    public enum Fallback: Sendable, Hashable {
        case enabled
        case disabled
    }
}
