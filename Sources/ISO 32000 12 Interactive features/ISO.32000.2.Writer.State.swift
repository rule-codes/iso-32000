import Byte
import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import IETF_RFC_3986
import IETF_RFC_4648
import IETF_RFC_5646
import ISO
import ISO_32000
import ISO_32000_9_Text
import Ownership
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Writer {

    struct State {
        let origin: Int
        var objectCount: Int = 0
        var objectOffsets: [Int: Int] = [:]
    }
}
