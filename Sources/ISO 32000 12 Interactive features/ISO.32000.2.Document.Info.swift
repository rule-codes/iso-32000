public import ISO
public import ISO_32000
import ISO_32000_3_Terms_and_definitions
public import ISO_32000_7_Syntax

extension ISO.`32000`.`2`.Document {

    public struct Info: Sendable {

        public var title: String?

        public var author: String?

        public var subject: String?

        public var keywords: String?

        public var creator: String?

        public var producer: String?

        public var creationDate: ISO.`32000`.`2`.Date?

        public var modificationDate: ISO.`32000`.`2`.Date?

        public init(
            title: String? = nil,
            author: String? = nil,
            subject: String? = nil,
            keywords: String? = nil,
            creator: String? = nil,
            producer: String? = nil,
            creationDate: ISO.`32000`.`2`.Date? = nil,
            modificationDate: ISO.`32000`.`2`.Date? = nil
        ) {
            self.title = title
            self.author = author
            self.subject = subject
            self.keywords = keywords
            self.creator = creator
            self.producer = producer
            self.creationDate = creationDate
            self.modificationDate = modificationDate
        }
    }
}

extension ISO.`32000`.`2`.Document.Info: Swift.Equatable {}
extension ISO.`32000`.`2`.Document.Info: Swift.Hashable {}
