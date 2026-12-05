public import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D

extension ISO.`32000` {

    public struct Text: Sendable, Equatable, Hashable {

        public var content: [Byte]

        /// The characters of the text WinAnsi and the fallback map cannot hold, left out of
        /// `content`. A renderer that draws this text throws for them.
        public var unencodable: [Unicode.Scalar]

        public var state: State

        public init(_ string: String, state: State = .init()) {
            let encoded = [Byte].encoded(
                string,
                encoding: ISO.`32000`.WinAnsiEncoding.self,
                withFallback: true,
                preservingControlChars: false
            )
            self.content = encoded.bytes
            self.unencodable = encoded.unencodable
            self.state = state
        }

        public init(bytes: [Byte], state: State = .init()) {
            self.content = bytes
            self.unencodable = []
            self.state = state
        }
    }
}

extension ISO.`32000`.Text {

    public var string: String? {
        String(winAnsi: content)
    }
}
