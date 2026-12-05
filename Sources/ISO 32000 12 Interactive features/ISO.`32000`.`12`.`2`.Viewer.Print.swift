public import Cardinal
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`12`.`2`.Viewer {

    public struct Print: Sendable, Hashable, Codable {

        public var area: ISO.`32000`.`12`.`2`.Boundary

        public var clip: ISO.`32000`.`12`.`2`.Boundary

        public var scaling: ISO.`32000`.`12`.`2`.Print.Scaling

        public var duplex: ISO.`32000`.`12`.`2`.Print.Duplex?

        public var pickTrayByPDFSize: Bool?

        public var pageRange: [ISO.`32000`.`12`.`2`.PageRange]?

        public var numCopies: Int?

        public init(
            area: ISO.`32000`.`12`.`2`.Boundary = .cropBox,
            clip: ISO.`32000`.`12`.`2`.Boundary = .cropBox,
            scaling: ISO.`32000`.`12`.`2`.Print.Scaling = .appDefault,
            duplex: ISO.`32000`.`12`.`2`.Print.Duplex? = nil,
            pickTrayByPDFSize: Bool? = nil,
            pageRange: [ISO.`32000`.`12`.`2`.PageRange]? = nil,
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

        @available(*, deprecated, message: "takes numCopies: Cardinal")
        @_disfavoredOverload
        public init(
            area: ISO.`32000`.`12`.`2`.Boundary = .cropBox,
            clip: ISO.`32000`.`12`.`2`.Boundary = .cropBox,
            scaling: ISO.`32000`.`12`.`2`.Print.Scaling = .appDefault,
            duplex: ISO.`32000`.`12`.`2`.Print.Duplex? = nil,
            pickTrayByPDFSize: Bool? = nil,
            pageRange: [ISO.`32000`.`12`.`2`.PageRange]? = nil,
            numCopies: (some BinaryInteger)? = Int?.none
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
