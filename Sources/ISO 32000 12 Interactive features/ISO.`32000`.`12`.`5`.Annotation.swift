public import Geometry
public import IETF_RFC_3986
public import IETF_RFC_5646
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
public import ISO_32000_8_Graphics
public import Ordinal

extension ISO.`32000`.`12`.`5` {

    public struct Annotation: Sendable, Hashable {

        public var rect: ISO.`32000`.UserSpace.Rectangle

        public var contents: String?

        public var name: String?

        public var modificationDate: ISO.`32000`.`7`.`9`.`4`.Date?

        public var flags: Options

        public var border: Border?

        public var color: Color?

        public var structParent: Int?

        public var fillOpacity: Double?

        public var strokeOpacity: Double?

        public var blendMode: ISO.`32000`.`8`.`4`.Graphics.State.Blend.Mode?

        public var language: IETF.RFC.`5646`.Tag?

        public var appearance: ISO.`32000`.`12`.`5`.Appearance?

        public var appearanceState: String?

        public var content: Content

        public init(
            rect: ISO.`32000`.UserSpace.Rectangle,
            content: Content,
            contents: String? = nil,
            name: String? = nil,
            modificationDate: ISO.`32000`.`7`.`9`.`4`.Date? = nil,
            border: Border? = nil,
            color: Color? = nil,
            structParent: Ordinal? = nil,
            fillOpacity: Double? = nil,
            strokeOpacity: Double? = nil,
            blendMode: ISO.`32000`.`8`.`4`.Graphics.State.Blend.Mode? = nil,
            language: IETF.RFC.`5646`.Tag? = nil,
            appearance: ISO.`32000`.`12`.`5`.Appearance? = nil,
            appearanceState: String? = nil,
            flags: Options = []
        ) {
            self.rect = rect
            self.content = content
            self.contents = contents
            self.name = name
            self.modificationDate = modificationDate
            self.flags = flags
            self.border = border
            self.color = color
            self.structParent = structParent.map { Int(bitPattern: $0) }
            self.fillOpacity = fillOpacity
            self.strokeOpacity = strokeOpacity
            self.blendMode = blendMode
            self.language = language
            self.appearance = appearance
            self.appearanceState = appearanceState
        }

        @available(*, deprecated, message: "takes structParent: Ordinal")
        @_disfavoredOverload
        public init(
            rect: ISO.`32000`.UserSpace.Rectangle,
            content: Content,
            contents: String? = nil,
            name: String? = nil,
            modificationDate: ISO.`32000`.`7`.`9`.`4`.Date? = nil,
            border: Border? = nil,
            color: Color? = nil,
            structParent: (some BinaryInteger)? = Int?.none,
            fillOpacity: Double? = nil,
            strokeOpacity: Double? = nil,
            blendMode: ISO.`32000`.`8`.`4`.Graphics.State.Blend.Mode? = nil,
            language: IETF.RFC.`5646`.Tag? = nil,
            appearance: ISO.`32000`.`12`.`5`.Appearance? = nil,
            appearanceState: String? = nil,
            flags: Options = []
        ) {
            self.rect = rect
            self.content = content
            self.contents = contents
            self.name = name
            self.modificationDate = modificationDate
            self.flags = flags
            self.border = border
            self.color = color
            self.structParent = structParent.map { Int(clamping: $0) }
            self.fillOpacity = fillOpacity
            self.strokeOpacity = strokeOpacity
            self.blendMode = blendMode
            self.language = language
            self.appearance = appearance
            self.appearanceState = appearanceState
        }
    }
}

extension ISO.`32000`.`12`.`5`.Annotation {

    public var subtype: Subtype { content.subtype }
}
