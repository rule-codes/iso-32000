public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics
import Space

extension ISO.`32000`.`2`.Text.Rendering {

    public enum Mode: Int, Sendable, Equatable, Hashable, Codable, CaseIterable {

        case fill = 0

        case stroke = 1

        case fillStroke = 2

        case invisible = 3

        case fillClip = 4

        case strokeClip = 5

        case fillStrokeClip = 6

        case clip = 7
    }
}

extension ISO.`32000`.`2`.Text.Rendering.Mode {

    public var fills: Bool {
        switch self {
        case .fill, .fillStroke, .fillClip, .fillStrokeClip:
            true

        case .stroke, .invisible, .strokeClip, .clip:
            false
        }
    }

    public var strokes: Bool {
        switch self {
        case .stroke, .fillStroke, .strokeClip, .fillStrokeClip:
            true

        case .fill, .invisible, .fillClip, .clip:
            false
        }
    }

    public var clips: Bool {
        switch self {
        case .fillClip, .strokeClip, .fillStrokeClip, .clip:
            true

        case .fill, .stroke, .fillStroke, .invisible:
            false
        }
    }

    public var isVisible: Bool {
        self != .invisible && self != .clip
    }
}
