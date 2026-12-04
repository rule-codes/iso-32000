import Geometry
public import ISO_32000_3_Terms_and_definitions
import Interval
import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State {

    public enum Compensation: String, Sendable, Codable, Hashable, CaseIterable {
        case off = "OFF"

        case on = "ON"

        case `default` = "Default"
    }
}
