public import ISO_32000_Shared
public import Ordinal
import RFC_3986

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
