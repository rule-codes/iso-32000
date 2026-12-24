import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
import Ownership

extension ISO.`32000`.`2`.Text {

    public enum SimpleFonts {}

    public typealias `6` = SimpleFonts
}

extension ISO.`32000`.`2`.Text.SimpleFonts {

    static func sanitizePostScriptName(_ name: String) -> String {
        var result = ""
        result.reserveCapacity(name.count)
        for char in name {
            if char == " " {
                result.append("_")
            } else {
                result.append(char)
            }
        }
        return result
    }
}
