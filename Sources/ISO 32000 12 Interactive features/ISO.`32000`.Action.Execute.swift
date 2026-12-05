public import ISO_32000_3_Terms_and_definitions
public import Ordinal
import IETF_RFC_3986

extension ISO.`32000`.Action {

    public struct Execute: Sendable, Hashable {

        public var annotation: Int

        public var command: Command

        public init(annotation: Ordinal, command: Command) {
            self.annotation = Int(bitPattern: annotation)
            self.command = command
        }

        @available(*, deprecated, message: "takes annotation: Ordinal")
        @_disfavoredOverload
        public init(annotation: some BinaryInteger, command: Command) {
            self.annotation = Int(clamping: annotation)
            self.command = command
        }
    }
}
