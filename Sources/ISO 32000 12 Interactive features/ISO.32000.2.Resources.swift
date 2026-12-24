public import ISO
public import ISO_32000
public import ISO_32000_7_Syntax
public import ISO_32000_8_Graphics
public import ISO_32000_9_Text

extension ISO.`32000`.`2` {
    public struct Resources: Sendable {

        public var fonts: [COS.Name: Font]

        public var xObjects: [COS.Name: Image]

        public init() {
            self.fonts = [:]
            self.xObjects = [:]
        }

        public init(fonts: [COS.Name: Font], xObjects: [COS.Name: Image] = [:]) {
            self.fonts = fonts
            self.xObjects = xObjects
        }
    }
}

extension ISO.`32000`.`2`.Resources: Swift.Equatable {}
extension ISO.`32000`.`2`.Resources: Swift.Hashable {}
