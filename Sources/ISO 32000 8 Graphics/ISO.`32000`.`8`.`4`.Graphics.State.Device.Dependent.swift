public import Geometry
public import ISO_32000_3_Terms_and_definitions
import Interval
import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State.Device {

    public struct Dependent: Sendable {
        public var strokingOverprint: Bool

        public var nonstrokingOverprint: Bool

        public var overprintMode: Int

        public var blackGeneration: ISO.`32000`.`8`.`4`.Graphics.State.FunctionOrDefault

        public var undercolorRemoval: ISO.`32000`.`8`.`4`.Graphics.State.FunctionOrDefault

        @available(*, deprecated, message: "Deprecated in PDF 2.0")
        public var transfer: ISO.`32000`.`8`.`4`.Graphics.State.FunctionOrDefault = .default

        public var halftone: ISO.`32000`.`8`.`4`.Graphics.State.HalftoneOrDefault

        public var halftoneOrigin: ISO.`32000`.`8`.`3`.`2`.`3`.UserSpace.Coordinate?

        public var flatness: Double

        public var smoothness: Double?

        public init() {
            self.strokingOverprint = false
            self.nonstrokingOverprint = false
            self.overprintMode = 0
            self.blackGeneration = .default
            self.undercolorRemoval = .default
            self.halftone = .default
            self.halftoneOrigin = nil
            self.flatness = 1.0
            self.smoothness = nil
        }
    }
}

extension ISO.`32000`.`8`.`4`.Graphics.State.Device.Dependent: Equatable {}

extension ISO.`32000`.`8`.`4`.Graphics.State.Device.Dependent: Hashable {}
