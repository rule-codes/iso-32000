public import Cardinal
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Viewer {

    public struct Print: Sendable, Hashable, Codable {

        public var area: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Boundary

        public var clip: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Boundary

        public var scaling: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Print.Scaling

        public var duplex: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Print.Duplex?

        public var pickTrayByPDFSize: Bool?

        public var pageRange: [ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.PageRange]?

        public var numCopies: Int?

        public init(
            area: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Boundary = .cropBox,
            clip: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Boundary = .cropBox,
            scaling: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Print.Scaling = .appDefault,
            duplex: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Print.Duplex? = nil,
            pickTrayByPDFSize: Bool? = nil,
            pageRange: [ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.PageRange]? = nil,
            numCopies: Cardinal? = nil
        ) {
            self.area = area
            self.clip = clip
            self.scaling = scaling
            self.duplex = duplex
            self.pickTrayByPDFSize = pickTrayByPDFSize
            self.pageRange = pageRange
            self.numCopies = numCopies.map { Int(clamping: $0) }
        }
    }
}
