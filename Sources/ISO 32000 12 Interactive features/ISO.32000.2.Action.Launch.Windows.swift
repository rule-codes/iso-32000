import IETF_RFC_3986
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Action.Launch {

    public struct Windows: Sendable, Hashable {

        public var file: Path

        public var directory: Path?

        public var operation: Operation?

        public var parameters: String?

        public init(
            file: Path,
            directory: Path? = nil,
            operation: Operation? = nil,
            parameters: String? = nil
        ) {
            self.file = file
            self.directory = directory
            self.operation = operation
            self.parameters = parameters
        }
    }
}
