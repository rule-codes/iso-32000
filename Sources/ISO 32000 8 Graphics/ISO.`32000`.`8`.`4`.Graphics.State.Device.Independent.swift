public import Geometry
public import ISO_32000_3_Terms_and_definitions
public import Interval
import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State.Device {

    public struct Independent<TextState: Sendable>: Sendable {
        public var ctm: ISO.`32000`.Transform<ISO_32000_3_Terms_and_definitions::UserSpace>

        public var strokingColorSpace: ISO.`32000`.`8`.`4`.Graphics.State.ColorSpace

        public var nonstrokingColorSpace: ISO.`32000`.`8`.`4`.Graphics.State.ColorSpace

        public var strokingColor: ISO.`32000`.`8`.`4`.Graphics.State.Color

        public var nonstrokingColor: ISO.`32000`.`8`.`4`.Graphics.State.Color

        public var textState: TextState

        public var lineWidth: ISO.`32000`.UserSpace.Width

        public var lineCap: ISO.`32000`.`8`.`4`.Graphics.State.Line.Cap

        public var lineJoin: ISO.`32000`.`8`.`4`.Graphics.State.Line.Join

        public var miterLimit: Scale<1, Double>

        public var dashPattern: ISO.`32000`.`8`.`4`.Graphics.State.Line.Dash.Pattern

        public var renderingIntent: ISO.`32000`.`8`.`4`.Graphics.State.Rendering.Intent

        public var strokeAdjustment: Bool

        public var blendMode: ISO.`32000`.`8`.`4`.Graphics.State.Blend.Mode

        public var softMask: ISO.`32000`.`8`.`4`.Graphics.State.SoftMask?

        public var strokingAlphaConstant: Interval.Unit<Double>

        public var nonstrokingAlphaConstant: Interval.Unit<Double>

        public var alphaSource: Bool

        public var blackPointCompensation: ISO.`32000`.`8`.`4`.Graphics.State.Compensation

        public init(
            ctm: ISO.`32000`.Transform<ISO_32000_3_Terms_and_definitions::UserSpace> = .identity,
            strokingColorSpace: ISO.`32000`.`8`.`4`.Graphics.State.ColorSpace = .deviceGray,
            nonstrokingColorSpace: ISO.`32000`.`8`.`4`.Graphics.State.ColorSpace = .deviceGray,
            strokingColor: ISO.`32000`.`8`.`4`.Graphics.State.Color = .gray(0),
            nonstrokingColor: ISO.`32000`.`8`.`4`.Graphics.State.Color = .gray(0),
            textState: TextState,
            lineWidth: ISO.`32000`.UserSpace.Width = .quantized(1),
            lineCap: ISO.`32000`.`8`.`4`.Graphics.State.Line.Cap = .butt,
            lineJoin: ISO.`32000`.`8`.`4`.Graphics.State.Line.Join = .miter,
            miterLimit: Scale<1, Double> = .init(10),
            dashPattern: ISO.`32000`.`8`.`4`.Graphics.State.Line.Dash.Pattern = .solid,
            renderingIntent: ISO.`32000`.`8`.`4`.Graphics.State.Rendering.Intent =
                .relativeColorimetric,
            strokeAdjustment: Bool = false,
            blendMode: ISO.`32000`.`8`.`4`.Graphics.State.Blend.Mode = .normal,
            softMask: ISO.`32000`.`8`.`4`.Graphics.State.SoftMask? = nil,
            strokingAlphaConstant: Interval.Unit<Double> = .one,
            nonstrokingAlphaConstant: Interval.Unit<Double> = .one,
            alphaSource: Bool = false,
            blackPointCompensation: ISO.`32000`.`8`.`4`.Graphics.State.Compensation =
                .default
        ) {
            self.ctm = ctm
            self.strokingColorSpace = strokingColorSpace
            self.nonstrokingColorSpace = nonstrokingColorSpace
            self.strokingColor = strokingColor
            self.nonstrokingColor = nonstrokingColor
            self.textState = textState
            self.lineWidth = lineWidth
            self.lineCap = lineCap
            self.lineJoin = lineJoin
            self.miterLimit = miterLimit
            self.dashPattern = dashPattern
            self.renderingIntent = renderingIntent
            self.strokeAdjustment = strokeAdjustment
            self.blendMode = blendMode
            self.softMask = softMask
            self.strokingAlphaConstant = strokingAlphaConstant
            self.nonstrokingAlphaConstant = nonstrokingAlphaConstant
            self.alphaSource = alphaSource
            self.blackPointCompensation = blackPointCompensation
        }
    }
}

extension ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent: Equatable
where TextState: Equatable {}

extension ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent: Hashable
where TextState: Hashable {}
