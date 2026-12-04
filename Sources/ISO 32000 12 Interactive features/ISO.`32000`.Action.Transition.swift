public import ISO_32000_Shared
public import RFC_3986

extension ISO.`32000`.Action {

    public struct Transition: Sendable, Hashable {

        public var trans: Parameters

        public init(trans: Parameters) {
            self.trans = trans
        }
    }
}
