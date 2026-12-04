public import Geometry
public import ISO_32000_7_Syntax
public import ISO_32000_8_Graphics
public import ISO_32000_Shared
public import RFC_3986
public import RFC_5646

extension ISO.`32000`.`12`.`5`.Annotation {

    public enum State: Sendable, Hashable {

        case marked

        case unmarked

        case accepted

        case rejected

        case cancelled

        case completed

        case none
    }
}

extension ISO.`32000`.`12`.`5`.Annotation.State {

    public var stateModel: ISO.`32000`.`12`.`5`.Annotation.StateModel {
        switch self {
        case .marked, .unmarked:
            return .marked

        case .accepted, .rejected, .cancelled, .completed, .none:
            return .review
        }
    }

    public var rawValue: String {
        switch self {
        case .marked: return "Marked"
        case .unmarked: return "Unmarked"
        case .accepted: return "Accepted"
        case .rejected: return "Rejected"
        case .cancelled: return "Cancelled"
        case .completed: return "Completed"
        case .none: return "None"
        }
    }
}
