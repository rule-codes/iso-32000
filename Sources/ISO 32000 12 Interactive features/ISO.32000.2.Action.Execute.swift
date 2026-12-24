import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions
public import Ordinal

extension ISO.`32000`.`2`.Action {

    public struct Execute: Sendable, Hashable {

        public var annotation: Int

        public var command: Command

        public init(annotation: Ordinal, command: Command) {
            self.annotation = Int(bitPattern: annotation)
            self.command = command
        }
    }
}
