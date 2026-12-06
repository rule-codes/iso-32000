import Byte
import Geometry
import IEC_61966
import IETF_RFC_3986
import IETF_RFC_4648
import IETF_RFC_5646
import ISO_32000_9_Text
import Ownership
import Standard_Library_Extensions
import Witness

extension ISO.`32000`.Writer {

    struct State {
        let origin: Int
        var objectCount: Int = 0
        var objectOffsets: [Int: Int] = [:]
    }
}
