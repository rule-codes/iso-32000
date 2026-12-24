public import Geometry
public import ISO
public import ISO_32000
public import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax
public import ISO_32000_8_Graphics
public import ISO_32000_9_Text

extension ISO.`32000`.`2` {

    public struct Page: Sendable {

        public var mediaBox: ISO.`32000`.`2`.UserSpace.Rectangle

        public var cropBox: ISO.`32000`.`2`.UserSpace.Rectangle?

        public var bleedBox: ISO.`32000`.`2`.UserSpace.Rectangle?

        public var trimBox: ISO.`32000`.`2`.UserSpace.Rectangle?

        public var artBox: ISO.`32000`.`2`.UserSpace.Rectangle?

        public var rotation: Angle.Degree.Value<Double>?

        public var contents: [ISO.`32000`.`2`.Content.Stream]

        public var resources: ISO.`32000`.`2`.Resources

        public var annotations: [ISO.`32000`.`2`.Annotation]

        public init(
            mediaBox: ISO.`32000`.`2`.UserSpace.Rectangle = .a4,
            cropBox: ISO.`32000`.`2`.UserSpace.Rectangle? = nil,
            bleedBox: ISO.`32000`.`2`.UserSpace.Rectangle? = nil,
            trimBox: ISO.`32000`.`2`.UserSpace.Rectangle? = nil,
            artBox: ISO.`32000`.`2`.UserSpace.Rectangle? = nil,
            rotation: Angle.Degree.Value<Double>? = nil,
            contents: [ISO.`32000`.`2`.Content.Stream] = [],
            resources: ISO.`32000`.`2`.Resources = ISO.`32000`.`2`.Resources(),
            annotations: [ISO.`32000`.`2`.Annotation] = []
        ) {
            self.mediaBox = mediaBox
            self.cropBox = cropBox
            self.bleedBox = bleedBox
            self.trimBox = trimBox
            self.artBox = artBox
            self.rotation = rotation
            self.contents = contents
            self.resources = resources
            self.annotations = annotations
        }

        public init(
            mediaBox: ISO.`32000`.`2`.UserSpace.Rectangle = .a4,
            content: ISO.`32000`.`2`.Content.Stream,
            resources: ISO.`32000`.`2`.Resources = ISO.`32000`.`2`.Resources(),
            annotations: [ISO.`32000`.`2`.Annotation] = []
        ) {
            self.mediaBox = mediaBox
            self.cropBox = nil
            self.bleedBox = nil
            self.trimBox = nil
            self.artBox = nil
            self.rotation = nil
            self.contents = [content]
            self.resources = resources
            self.annotations = annotations
        }

    }
}

extension ISO.`32000`.`2`.Page {

    @available(*, deprecated, message: "use ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.PageRange")
    public typealias Range = ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.PageRange

    public static func empty(size: ISO.`32000`.`2`.UserSpace.Rectangle = .a4) -> Self {
        Self(mediaBox: size)
    }
}

extension ISO.`32000`.`2`.Page {

    public var width: ISO.`32000`.`2`.UserSpace.Width { mediaBox.width }

    public var height: ISO.`32000`.`2`.UserSpace.Height { mediaBox.height }

    public var effectiveCropBox: ISO.`32000`.`2`.UserSpace.Rectangle {
        cropBox ?? mediaBox
    }

    public var effectiveBleedBox: ISO.`32000`.`2`.UserSpace.Rectangle {
        bleedBox ?? effectiveCropBox
    }

    public var effectiveTrimBox: ISO.`32000`.`2`.UserSpace.Rectangle {
        trimBox ?? effectiveCropBox
    }

    public var effectiveArtBox: ISO.`32000`.`2`.UserSpace.Rectangle {
        artBox ?? effectiveCropBox
    }
}

extension ISO.`32000`.`2`.Resources {

    @discardableResult
    public mutating func addFont(_ font: ISO.`32000`.`2`.Font) -> ISO.`32000`.`2`.COS.Name {
        let name = font.resourceName
        fonts[name] = font
        return name
    }

    @discardableResult
    public mutating func addImage(_ image: ISO.`32000`.`2`.Image) -> ISO.`32000`.`2`.COS.Name {
        let name = image.resourceName
        xObjects[name] = image
        return name
    }
}

extension ISO.`32000`.`2`.Page: Swift.Equatable {}
extension ISO.`32000`.`2`.Page: Swift.Hashable {}
