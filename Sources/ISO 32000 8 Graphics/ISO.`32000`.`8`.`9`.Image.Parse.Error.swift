internal import Binary
public import Byte
public import ISO_32000_7_Syntax
public import ISO_32000_Shared
import Synchronization

extension ISO.`32000`.`8`.`9`.Image.Parse {

    public enum Error: Swift::Error, Sendable, Hashable {

        case invalidHeader

        case unsupportedColorSpace(components: Int)

        case truncatedData

        case missingMarker

        case unsupportedFormat
    }
}
