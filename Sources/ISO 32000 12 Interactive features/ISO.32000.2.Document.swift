public import ISO
public import ISO_32000
public import ISO_32000_7_Syntax

extension ISO.`32000`.`2` {

    public struct Document: Sendable {

        public var version: Version

        public var info: Info?

        public var pages: [Page]

        public var outline: Outline.Root?

        public var viewer: Viewer?

        public init(
            version: Version = .default,
            info: Info? = nil,
            pages: [Page] = [],
            outline: Outline.Root? = nil,
            viewer: Viewer? = nil
        ) {
            self.version = version
            self.info = info
            self.pages = pages
            self.outline = outline
            self.viewer = viewer
        }
    }
}

extension ISO.`32000`.`2`.Document: Swift.Equatable {}
extension ISO.`32000`.`2`.Document: Swift.Hashable {}
