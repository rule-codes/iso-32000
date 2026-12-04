public import ISO_32000_Shared
import RFC_3986

extension ISO.`32000`.Action.SetOCGState {

    public struct StateChange: Sendable, Hashable {

        public var command: Command

        public var ocgs: [Int]

        public init(command: Command, ocgs: [Int]) {
            self.command = command
            self.ocgs = ocgs
        }
    }
}
