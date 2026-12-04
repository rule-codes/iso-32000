public import Geometry
public import ISO_32000_Shared
public import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State.BlackPoint {

    public enum Compensation: String, Sendable, Codable, Hashable, CaseIterable {
        case off = "OFF"

        case on = "ON"

        case `default` = "Default"
    }
}
