public import ISO_32000_3_Terms_and_definitions
import IETF_RFC_3986

extension ISO.`32000`.Action.OCG {

    public struct StateChange: Sendable, Hashable {

        public var command: Command

        public var ocgs: [Int]

        public init(command: Command, ocgs: [Int]) {
            self.command = command
            self.ocgs = ocgs
        }
    }
}
