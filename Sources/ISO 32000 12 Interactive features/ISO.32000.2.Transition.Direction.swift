import Geometry
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Transition {

    public enum Direction: Sendable, Equatable, Hashable, Codable {

        case leftToRight

        case bottomToTop

        case rightToLeft

        case topToBottom

        case diagonal

        case none
    }
}

extension ISO.`32000`.`2`.Transition.Direction {

    public var degrees: Int? {
        switch self {
        case .leftToRight: return 0
        case .bottomToTop: return 90
        case .rightToLeft: return 180
        case .topToBottom: return 270
        case .diagonal: return 315
        case .none: return nil
        }
    }
}
