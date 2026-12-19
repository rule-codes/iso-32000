public import Cardinal
public import Geometry
public import IEC
public import IEC_61966
public import IEC_61966_2_1
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000` {

    public enum Outline {}
}

extension ISO.`32000`.Outline {

    public static func build(
        from headings: [(
            level: Int,
            title: String,
            pageIndex: Int,
            yPosition: ISO.`32000`.UserSpace.Y
        )],
        openToLevel: Cardinal = 1,
        color: IEC.`61966`.`2`.`1`.SRGB? = nil,
        flags: ItemOptions = []
    ) -> Root {
        guard !headings.isEmpty else { return Root() }

        var rootItems: [Item] = []
        rootItems.reserveCapacity(headings.count)
        var stack: [(level: Int, item: Item)] = []
        stack.reserveCapacity(headings.count)

        for heading in headings {
            let destination = ISO.`32000`.Destination.xyz(
                page: heading.pageIndex,
                left: nil,
                top: heading.yPosition,
                zoom: nil
            )

            let item = Item(
                title: heading.title,
                target: .destination(destination),
                children: [],
                isOpen: heading.level <= Int(clamping: openToLevel),
                color: color,
                flags: flags
            )

            while let last = stack.last, last.level >= heading.level {
                let (_, child) = stack.removeLast()
                if stack.isEmpty {
                    rootItems.append(child)
                } else {
                    var (parentLevel, parentItem) = stack.removeLast()
                    parentItem = Item(
                        title: parentItem.title,
                        target: parentItem.target,
                        children: parentItem.children + [child],
                        isOpen: parentItem.isOpen,
                        color: parentItem.color,
                        flags: parentItem.flags
                    )
                    stack.append((parentLevel, parentItem))
                }
            }

            stack.append((heading.level, item))
        }

        while let (_, child) = stack.popLast() {
            if stack.isEmpty {
                rootItems.append(child)
            } else {
                var (parentLevel, parentItem) = stack.removeLast()
                parentItem = Item(
                    title: parentItem.title,
                    target: parentItem.target,
                    children: parentItem.children + [child],
                    isOpen: parentItem.isOpen,
                    color: parentItem.color,
                    flags: parentItem.flags
                )
                stack.append((parentLevel, parentItem))
            }
        }

        return Root(items: rootItems)
    }

    @available(*, deprecated, message: "takes openToLevel: Cardinal")
    @_disfavoredOverload
    public static func build(
        from headings: [(
            level: Int,
            title: String,
            pageIndex: Int,
            yPosition: ISO.`32000`.UserSpace.Y
        )],
        openToLevel: some BinaryInteger = Int(1),
        color: IEC.`61966`.`2`.`1`.SRGB? = nil,
        flags: ItemOptions = []
    ) -> Root {
        build(
            from: headings,
            openToLevel: Cardinal(UInt(clamping: openToLevel)),
            color: color,
            flags: flags
        )
    }
}
