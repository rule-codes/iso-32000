import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public struct OCG: Sendable, Hashable {

        public var state: [StateChange]

        public var preserveRB: Bool

        public init(state: [StateChange], preserveRB: Bool = true) {
            self.state = state
            self.preserveRB = preserveRB
        }
    }
}
