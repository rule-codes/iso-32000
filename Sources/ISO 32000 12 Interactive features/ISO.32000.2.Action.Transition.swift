import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action {

    public struct Transition: Sendable, Hashable {

        public var trans: Parameters

        public init(trans: Parameters) {
            self.trans = trans
        }
    }
}
