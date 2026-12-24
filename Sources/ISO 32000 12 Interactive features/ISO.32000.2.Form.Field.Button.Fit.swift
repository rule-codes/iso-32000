import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Form.Field.Button {

    public struct Fit: Sendable, Hashable {

        public var scaleMode: ScaleMode

        public var proportional: Bool

        public var horizontalAlignment: Double

        public var verticalAlignment: Double

        public var fitToBounds: Bool

        public init(
            scaleMode: ScaleMode = .always,
            proportional: Bool = true,
            horizontalAlignment: Double = 0.5,
            verticalAlignment: Double = 0.5,
            fitToBounds: Bool = false
        ) {
            self.scaleMode = scaleMode
            self.proportional = proportional
            self.horizontalAlignment = horizontalAlignment
            self.verticalAlignment = verticalAlignment
            self.fitToBounds = fitToBounds
        }
    }
}
