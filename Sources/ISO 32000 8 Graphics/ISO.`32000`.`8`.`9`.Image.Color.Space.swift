internal import Binary
public import Byte
public import ISO_32000_7_Syntax
public import ISO_32000_Shared
import Synchronization

extension ISO.`32000`.`8`.`9`.Image.Color {

    public enum Space: Sendable, Hashable {

        case deviceGray

        case deviceRGB

        case deviceCMYK
    }
}

extension ISO.`32000`.`8`.`9`.Image.Color.Space {

    public var components: Int {
        switch self {
        case .deviceGray: 1
        case .deviceRGB: 3
        case .deviceCMYK: 4
        }
    }
}
