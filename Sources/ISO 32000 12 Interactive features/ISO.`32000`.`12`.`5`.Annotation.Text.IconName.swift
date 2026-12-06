import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`12`.`5`.Annotation.Text {

    public enum IconName: String, Sendable, Hashable, Codable, CaseIterable {
        case comment = "Comment"
        case key = "Key"
        case note = "Note"
        case help = "Help"
        case newParagraph = "NewParagraph"
        case paragraph = "Paragraph"
        case insert = "Insert"
    }
}
