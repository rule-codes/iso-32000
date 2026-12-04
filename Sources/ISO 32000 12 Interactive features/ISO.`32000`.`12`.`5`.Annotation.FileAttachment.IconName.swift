import Geometry
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
public import ISO_32000_Shared
import RFC_3986
import RFC_5646

extension ISO.`32000`.`12`.`5`.Annotation.FileAttachment {

    public enum IconName: String, Sendable, Hashable, Codable, CaseIterable {
        case graph = "Graph"
        case pushPin = "PushPin"
        case paperclip = "Paperclip"
        case tag = "Tag"
    }
}
