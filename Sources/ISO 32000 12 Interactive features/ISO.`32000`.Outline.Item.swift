import Geometry
public import IEC_61966
import ISO_32000_8_Graphics
public import ISO_32000_Shared

extension ISO.`32000`.Outline {

    public struct Item: Sendable {

        public var title: String

        public var target: Target?

        public var children: [Item]

        public var isOpen: Bool

        public var color: ISO.`32000`.DeviceRGB?

        public var flags: ItemOptions

        public init(
            title: String,
            target: Target? = nil,
            children: [Item] = [],
            isOpen: Bool = true,
            color: ISO.`32000`.DeviceRGB? = nil,
            flags: ItemOptions = []
        ) {
            self.title = title
            self.target = target
            self.children = children
            self.isOpen = isOpen
            self.color = color
            self.flags = flags
        }

        public init(
            title: String,
            destination: ISO.`32000`.Destination,
            children: [Item] = [],
            color: ISO.`32000`.DeviceRGB? = nil,
            flags: ItemOptions = []
        ) {
            self.init(
                title: title,
                target: .destination(destination),
                children: children,
                color: color,
                flags: flags
            )
        }

        @available(*, deprecated, message: "use init(title:target:children:isOpen:color:flags:) with target: .destination(_:) to set isOpen")
        @_disfavoredOverload
        public init(
            title: String,
            destination: ISO.`32000`.Destination,
            children: [Item] = [],
            isOpen: Bool = true,
            color: ISO.`32000`.DeviceRGB? = nil,
            flags: ItemOptions = []
        ) {
            self.init(
                title: title,
                target: .destination(destination),
                children: children,
                isOpen: isOpen,
                color: color,
                flags: flags
            )
        }
    }
}

extension ISO.`32000`.Outline.Item {

    public var visibleDescendantCount: Int {
        guard !children.isEmpty else { return 1 }
        guard isOpen else {
            return 1
        }
        return 1 + children.reduce(0) { $0 + $1.visibleDescendantCount }
    }
}
