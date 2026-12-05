public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000` {

    /// The characters an encoding cannot hold, even through ``ISO_32000/unicodeFallbackMap``.
    ///
    /// Each character is listed once, in the order it first appears. Nothing writes `?` in
    /// their place: a font that covers them has to be embedded instead.
    public struct Unencodable: Swift.Error, Sendable, Hashable {

        public let scalars: [Unicode.Scalar]

        public init(_ scalars: [Unicode.Scalar]) {
            self.scalars = scalars
        }
    }
}
