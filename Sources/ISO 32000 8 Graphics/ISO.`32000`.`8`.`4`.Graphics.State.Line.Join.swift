public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State.Line {

    public enum Join: Int, Sendable, Codable, Hashable, CaseIterable {
        case miter = 0

        case round = 1

        case bevel = 2
    }
}
