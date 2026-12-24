import Geometry
public import ISO_32000_3_Terms_and_definitions
import Interval
import Numeric
import Quantizer

extension ISO.`32000`.`2`.Graphics.State.Line {

    public enum Cap: Int, Sendable, Codable, Hashable, CaseIterable {
        case butt = 0

        case round = 1

        case projectingSquare = 2
    }
}
