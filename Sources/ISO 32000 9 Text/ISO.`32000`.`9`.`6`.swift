import Byte
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_Annex_D
public import ISO_32000_3_Terms_and_definitions
import Ownership

extension ISO.`32000`.`9` {

    public enum `6` {}
}

extension ISO.`32000`.`9`.`6` {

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
