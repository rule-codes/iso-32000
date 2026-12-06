import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.Action {

    public struct Thread: Sendable, Hashable {

        // swift-linter:disable:next raw concept
        // REASON: A PDF file specification string (ISO 32000 7.11.2), in PDF's own platform-independent syntax, whatever machine reads the document; looked at Path and File.Path, which hold this platform's paths, and RFC_3986.URI, which it isn't; ISO 32000 has no file specification type of its own.
        public var file: String?

        public var thread: Target

        public var bead: Bead?

        public init(
            thread: Target,
            // swift-linter:disable:next raw concept
            // REASON: A PDF file specification string (ISO 32000 7.11.2), in PDF's own platform-independent syntax, whatever machine reads the document; looked at Path and File.Path, which hold this platform's paths, and RFC_3986.URI, which it isn't; ISO 32000 has no file specification type of its own.
            file: String? = nil,
            bead: Bead? = nil
        ) {
            self.thread = thread
            self.file = file
            self.bead = bead
        }
    }
}
