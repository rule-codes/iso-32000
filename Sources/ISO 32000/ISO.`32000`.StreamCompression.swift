import Byte
import Geometry
import IEC_61966
import IETF_RFC_3986
import IETF_RFC_4648
import IETF_RFC_5646
import ISO_32000_9_Text
import Ownership
import Standard_Library_Extensions
public import Witness

extension ISO.`32000` {

    public struct StreamCompression: Sendable, Witness.`Protocol` {
        private let _compress: @Sendable ([Byte], inout [Byte]) -> Void

        public init(compress: @escaping @Sendable ([Byte], inout [Byte]) -> Void) {
            self._compress = compress
        }
    }
}

extension ISO.`32000`.StreamCompression {

    public func compress(_ input: [Byte], into output: inout [Byte]) {
        _compress(input, &output)
    }
}
