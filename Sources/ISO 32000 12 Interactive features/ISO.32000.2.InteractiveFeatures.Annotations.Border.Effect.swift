import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border {

    public struct Effect: Sendable, Hashable {

        public var effect: Kind

        public var intensity: Double

        public init(effect: Kind = .none, intensity: Double = 0) {
            self.effect = effect
            self.intensity = intensity
        }
    }
}
