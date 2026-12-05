public import ISO_32000_3_Terms_and_definitions
public import Ordinal
import IETF_RFC_3986

extension ISO.`32000`.Action {

    public struct GoToDp: Sendable, Hashable {

        public var dpart: Int

        public init(dpart: Ordinal) {
            self.dpart = Int(bitPattern: dpart)
        }

        @available(*, deprecated, message: "takes dpart: Ordinal")
        @_disfavoredOverload
        public init(dpart: some BinaryInteger) {
            self.dpart = Int(clamping: dpart)
        }
    }
}
