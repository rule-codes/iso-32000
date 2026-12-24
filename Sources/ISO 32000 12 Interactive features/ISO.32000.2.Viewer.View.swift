public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Viewer {

    public struct View: Sendable, Hashable, Codable {

        public var area: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Boundary

        public var clip: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Boundary

        public init(
            area: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Boundary = .cropBox,
            clip: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Boundary = .cropBox
        ) {
            self.area = area
            self.clip = clip
        }
    }
}
