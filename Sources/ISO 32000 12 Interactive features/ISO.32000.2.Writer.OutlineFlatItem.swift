import Byte
import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import IETF_RFC_3986
import IETF_RFC_4648
import IETF_RFC_5646
public import ISO
public import ISO_32000
import ISO_32000_9_Text
import Ownership
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Writer {

    struct OutlineFlatItem {
        let item: ISO.`32000`.`2`.Outline.Item
        let objNum: Int
        let parentObjNum: Int
        let prevObjNum: Int?
        let nextObjNum: Int?
        let firstChildObjNum: Int?
        let lastChildObjNum: Int?
    }
}
