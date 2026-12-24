import Geometry
import IETF_RFC_3986
import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics

extension ISO.`32000`.`2`.Annotation {

    public struct Line: Sendable, Hashable {

        public var startX: Double

        public var startY: Double

        public var endX: Double

        public var endY: Double

        public var startLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding

        public var endLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding

        public var interiorColor: Color?

        public var leaderLineLength: Double

        public var leaderLineExtension: Double

        public var leaderLineOffset: Double

        public var hasCaption: Bool

        public var captionPosition: CaptionPosition

        public var captionOffsetX: Double

        public var captionOffsetY: Double

        public var intent: Intent?

        public init(
            startX: Double,
            startY: Double,
            endX: Double,
            endY: Double,
            startLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding = .none,
            endLineEnding: ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding = .none,
            interiorColor: Color? = nil,
            leaderLineLength: Double = 0,
            leaderLineExtension: Double = 0,
            leaderLineOffset: Double = 0,
            hasCaption: Bool = false,
            captionPosition: CaptionPosition = .inline,
            captionOffsetX: Double = 0,
            captionOffsetY: Double = 0,
            intent: Intent? = nil
        ) {
            self.startX = startX
            self.startY = startY
            self.endX = endX
            self.endY = endY
            self.startLineEnding = startLineEnding
            self.endLineEnding = endLineEnding
            self.interiorColor = interiorColor
            self.leaderLineLength = leaderLineLength
            self.leaderLineExtension = leaderLineExtension
            self.leaderLineOffset = leaderLineOffset
            self.hasCaption = hasCaption
            self.captionPosition = captionPosition
            self.captionOffsetX = captionOffsetX
            self.captionOffsetY = captionOffsetY
            self.intent = intent
        }
    }
}
