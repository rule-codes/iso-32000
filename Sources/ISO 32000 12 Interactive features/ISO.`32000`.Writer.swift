public import Byte
import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
import IETF_RFC_3986
import IETF_RFC_4648
import IETF_RFC_5646
public import ISO
import ISO_14496_22
public import ISO_32000
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_9_Text
import ISO_32000_Annex_D
import Ordinal
import Ownership
import Standard_Library_Extensions

extension ISO.`32000` {

    public struct Writer: Sendable {

        public var compression: StreamCompression?

        public init(compression: StreamCompression? = nil) {
            self.compression = compression
        }
    }
}

extension ISO.`32000`.Writer {

    public mutating func write<Buffer: RangeReplaceableCollection>(
        _ document: ISO.`32000`.Document,
        into buffer: inout Buffer
    ) throws(Error) where Buffer.Element == Byte {
        var state = State(origin: buffer.count)

        writeHeader(document.version, into: &buffer)

        buffer.append(contentsOf: "%\u{E2}\u{E3}\u{CF}\u{D3}\n".utf8.lazy.map(Byte.init(bitPattern:)))

        let pageResources = document.pages.map(Self.resources(of:))

        var allFonts: [ISO.`32000`.COS.Name: ISO.`32000`.Font] = [:]
        for resources in pageResources {
            for (name, font) in resources.fonts {
                allFonts[name] = font
            }
        }

        var allGlyphs: [ISO.`32000`.COS.Name: Set<UInt16>] = [:]
        for page in document.pages {
            for content in page.contents {
                for (name, glyphs) in content.glyphsUsed {
                    allGlyphs[name, default: []].formUnion(glyphs)
                }
            }
        }

        var allImages: [ISO.`32000`.COS.Name: ISO.`32000`.Image] = [:]
        for resources in pageResources {
            for (name, image) in resources.xObjects {
                allImages[name] = image
            }
        }

        var fontRefs: [ISO.`32000`.COS.Name: ISO.`32000`.COS.IndirectReference] = [:]
        for (name, font) in allFonts.sorted(by: { $0.key < $1.key }) {
            if let embedded = font.embeddedSource {

                let fontRef = writeEmbeddedCompositeFont(
                    font: font,
                    embedded: embedded,
                    glyphs: allGlyphs[name] ?? [],
                    state: &state,
                    into: &buffer
                )
                fontRefs[name] = fontRef
            } else {

                let objNum = state.nextObjectNumber()
                fontRefs[name] = ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: objNum)))

                var fontDict = ISO.`32000`.COS.Dictionary()
                fontDict[.type] = .name(.font)
                fontDict[.subtype] = .name(.type1)
                fontDict[.baseFont] = .name(font.baseFontName)

                if font.family != .zapfDingbats && font.family != .symbol {
                    fontDict[.encoding] = .name(.winAnsiEncoding)
                }

                state.objectOffsets[objNum] = buffer.count - state.origin
                writeIndirectObject(objNum, object: .dictionary(fontDict), into: &buffer)
            }
        }

        var imageRefs: [ISO.`32000`.COS.Name: ISO.`32000`.COS.IndirectReference] = [:]
        for (name, image) in allImages.sorted(by: { $0.key < $1.key }) {
            let objNum = state.nextObjectNumber()
            imageRefs[name] = ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: objNum)))

            var imageDict = ISO.`32000`.COS.Dictionary()
            imageDict[.type] = .name(.xObject)
            imageDict[.subtype] = .name(.image)
            imageDict[.width] = .integer(Int64(image.pixelWidth))
            imageDict[.height] = .integer(Int64(image.pixelHeight))
            imageDict[.bitsPerComponent] = .integer(Int64(image.bitsPerComponent))

            switch image.colorSpace {
            case .deviceGray:
                imageDict[.colorSpace] = .name(.deviceGray)

            case .deviceRGB:
                imageDict[.colorSpace] = .name(.deviceRGB)

            case .deviceCMYK:
                imageDict[.colorSpace] = .name(.deviceCMYK)
            }

            switch image.filter {
            case .dctDecode:
                imageDict[.filter] = .name(.dctDecode)

            case .flateDecode:
                imageDict[.filter] = .name(.flateDecode)
            }

            if let softMask = image.softMask {
                let maskNum = state.nextObjectNumber()
                imageDict[.sMask] = .reference(ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: maskNum))))

                var maskDict = ISO.`32000`.COS.Dictionary()
                maskDict[.type] = .name(.xObject)
                maskDict[.subtype] = .name(.image)
                maskDict[.width] = .integer(Int64(image.pixelWidth))
                maskDict[.height] = .integer(Int64(image.pixelHeight))
                maskDict[.colorSpace] = .name(.deviceGray)
                maskDict[.bitsPerComponent] = .integer(8)
                maskDict[.filter] = .name(.flateDecode)

                let maskStream = ISO.`32000`.COS.Stream(dictionary: maskDict, data: softMask)
                state.objectOffsets[maskNum] = buffer.count - state.origin
                writeIndirectObject(maskNum, object: .stream(maskStream), into: &buffer)
            }

            let stream = ISO.`32000`.COS.Stream(dictionary: imageDict, data: image.data)
            state.objectOffsets[objNum] = buffer.count - state.origin
            writeIndirectObject(objNum, object: .stream(stream), into: &buffer)
        }

        var contentRefs: [[ISO.`32000`.COS.IndirectReference]] = []
        contentRefs.reserveCapacity(document.pages.count)
        for page in document.pages {
            var pageContentRefs: [ISO.`32000`.COS.IndirectReference] = []
            pageContentRefs.reserveCapacity(page.contents.count)
            for content in page.contents {
                let objNum = state.nextObjectNumber()
                pageContentRefs.append(ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: objNum))))

                var streamData = content.data
                var streamDict = ISO.`32000`.COS.Dictionary()

                if let compress = compression {
                    var compressed: [Byte] = []
                    compress.compress(streamData, into: &compressed)
                    if compressed.count < streamData.count {
                        streamData = compressed
                        streamDict[.filter] = .name(.flateDecode)
                    }
                }

                let stream = ISO.`32000`.COS.Stream(dictionary: streamDict, data: streamData)
                state.objectOffsets[objNum] = buffer.count - state.origin
                writeIndirectObject(objNum, object: .stream(stream), into: &buffer)
            }
            contentRefs.append(pageContentRefs)
        }

        let pagesObjNum = state.nextObjectNumber()
        let pagesRef = ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: pagesObjNum)))

        var pageRefs: [ISO.`32000`.COS.IndirectReference] = []
        pageRefs.reserveCapacity(document.pages.count)
        for _ in document.pages {
            let objNum = state.nextObjectNumber()
            pageRefs.append(ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: objNum))))
        }

        var annotRefs: [[ISO.`32000`.COS.IndirectReference]] = []
        annotRefs.reserveCapacity(document.pages.count)
        for page in document.pages {
            var pageAnnotRefs: [ISO.`32000`.COS.IndirectReference] = []
            pageAnnotRefs.reserveCapacity(page.annotations.count)
            for annotation in page.annotations {
                let objNum = state.nextObjectNumber()
                pageAnnotRefs.append(ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: objNum))))

                var annotDict = ISO.`32000`.COS.Dictionary()
                annotDict[.type] = .name(.annot)
                annotDict[.subtype] = .name(annotation.subtype.name)
                annotDict[.rect] = ISO.`32000`.COS.Object(annotation.rect)

                if let contents = annotation.contents {
                    annotDict[.contents] = .string(ISO.`32000`.COS.StringValue(contents))
                }
                if let name = annotation.name {
                    annotDict[.nm] = .string(ISO.`32000`.COS.StringValue(name))
                }
                if let modificationDate = annotation.modificationDate {
                    annotDict[.m] = .string(ISO.`32000`.COS.StringValue(modificationDate.description))
                }
                if !annotation.flags.isEmpty {
                    // swift-linter:disable:next raw value access
                    // REASON: The PDF entry holds this option set's bits as an integer (ISO 32000 table entry /F or /Flags); the bits are the option set's own representation.
                    annotDict[.f] = .integer(Int64(annotation.flags.rawValue))
                }

                if let border = annotation.border {
                    var entries: [ISO.`32000`.COS.Object] = [
                        .real(border.horizontalRadius),
                        .real(border.verticalRadius),
                        .real(border.width),
                    ]
                    if let dashArray = border.dashArray {
                        entries.append(.array(dashArray.map { .real($0) }))
                    }
                    annotDict[.border] = .array(entries)
                }

                if let color = annotation.color {
                    annotDict[.c] = Self.object(color)
                }
                if let structParent = annotation.structParent {
                    annotDict[.structParent] = .integer(Int64(structParent))
                }
                if let strokeOpacity = annotation.strokeOpacity {
                    annotDict[.strokingAlpha] = .real(strokeOpacity)
                }
                if let fillOpacity = annotation.fillOpacity {
                    annotDict[.nonStrokingAlpha] = .real(fillOpacity)
                }
                if let blendMode = annotation.blendMode {
                    annotDict[.bm] = .name(Self.name(blendMode))
                }
                if let language = annotation.language {
                    annotDict[.lang] = .string(ISO.`32000`.COS.StringValue(language.value))
                }
                if let appearance = annotation.appearance {
                    annotDict[.ap] = try writeAppearance(
                        appearance,
                        rect: annotation.rect,
                        state: &state,
                        into: &buffer
                    )
                }
                if let appearanceState = annotation.appearanceState {
                    annotDict[.appearanceState] = try .name(Self.name(given: appearanceState))
                }

                switch annotation.content {
                case .link(let link):
                    switch link.target {
                    case .uri(let uri):

                        var actionDict = ISO.`32000`.COS.Dictionary()
                        actionDict[.s] = .name(.uri)
                        actionDict[.uri] = .string(ISO.`32000`.COS.StringValue(uri.value))
                        annotDict[.a] = .dictionary(actionDict)

                    case .destination(let dest):

                        annotDict[.dest] = try serializeDestination(dest, pageRefs: pageRefs)
                    }

                    if link.highlightMode != .invert {
                        annotDict[.h] = .name(Self.name(link.highlightMode))
                    }
                    if let quadPoints = link.quadPoints {
                        annotDict[.quadPoints] = .array(
                            quadPoints.flatMap { quadrilateral in
                                quadrilateral.vertexArray.flatMap { point -> [ISO.`32000`.COS.Object] in
                                    [.real(point[0]), .real(point[1])]
                                }
                            }
                        )
                    }

                default:

                    throw .unsupportedAnnotation(annotation.subtype)
                }

                state.objectOffsets[objNum] = buffer.count - state.origin
                writeIndirectObject(objNum, object: .dictionary(annotDict), into: &buffer)
            }
            annotRefs.append(pageAnnotRefs)
        }

        for (i, page) in document.pages.enumerated() {
            let pageRef = pageRefs[i]

            var pageDict = ISO.`32000`.COS.Dictionary()
            pageDict[.type] = .name(.page)
            pageDict[.parent] = .reference(pagesRef)
            pageDict[.mediaBox] = ISO.`32000`.COS.Object(page.mediaBox)

            if let cropBox = page.cropBox {
                pageDict[.cropBox] = ISO.`32000`.COS.Object(cropBox)
            }

            if let bleedBox = page.bleedBox {
                pageDict[.bleedBox] = ISO.`32000`.COS.Object(bleedBox)
            }

            if let trimBox = page.trimBox {
                pageDict[.trimBox] = ISO.`32000`.COS.Object(trimBox)
            }

            if let artBox = page.artBox {
                pageDict[.artBox] = ISO.`32000`.COS.Object(artBox)
            }

            if let rotation = page.rotation, rotation.underlying != 0 {
                pageDict[.rotate] = .integer(Int64(rotation.underlying))
            }

            if contentRefs[i].count == 1 {
                pageDict[.contents] = .reference(contentRefs[i][0])
            } else if contentRefs[i].count > 1 {
                pageDict[.contents] = .array(contentRefs[i].map { .reference($0) })
            }

            if !annotRefs[i].isEmpty {
                pageDict[.annots] = .array(annotRefs[i].map { .reference($0) })
            }

            let resources = pageResources[i]
            var resourcesDict = ISO.`32000`.COS.Dictionary()

            if !resources.fonts.isEmpty {
                var fontResourceDict = ISO.`32000`.COS.Dictionary()
                for name in resources.fonts.keys
                    .sorted()
                {
                    if let ref = fontRefs[name] {
                        fontResourceDict[name] = .reference(ref)
                    }
                }
                resourcesDict[.font] = .dictionary(fontResourceDict)
            }

            if !resources.xObjects.isEmpty {
                var xObjectDict = ISO.`32000`.COS.Dictionary()
                for name in resources.xObjects.keys
                    .sorted()
                {
                    if let ref = imageRefs[name] {
                        xObjectDict[name] = .reference(ref)
                    }
                }
                resourcesDict[.xObject] = .dictionary(xObjectDict)
            }

            var procSetArray: [ISO.`32000`.COS.Object] = [.name(.pdf), .name(.text)]
            if !resources.xObjects.isEmpty {
                procSetArray.append(ISO.`32000`.COS.Object.name(.imagec))
                procSetArray.append(ISO.`32000`.COS.Object.name(.imageb))
            }
            resourcesDict[.procSet] = .array(procSetArray)

            pageDict[.resources] = .dictionary(resourcesDict)

            state.objectOffsets[pageRef.objectNumber] = buffer.count - state.origin
            writeIndirectObject(
                pageRef.objectNumber,
                object: .dictionary(pageDict),
                into: &buffer
            )
        }

        var pagesDict = ISO.`32000`.COS.Dictionary()
        pagesDict[.type] = .name(.pages)
        pagesDict[.kids] = .array(pageRefs.map { .reference($0) })
        pagesDict[.count] = .integer(Int64(document.pages.count))

        state.objectOffsets[pagesObjNum] = buffer.count - state.origin
        writeIndirectObject(pagesObjNum, object: .dictionary(pagesDict), into: &buffer)

        var outlineRef: ISO.`32000`.COS.IndirectReference?
        if let outline = document.outline, !outline.isEmpty {
            outlineRef = try writeOutline(outline, pageRefs: pageRefs, state: &state, into: &buffer)
        }

        let catalogObjNum = state.nextObjectNumber()
        var catalogDict = ISO.`32000`.COS.Dictionary()
        catalogDict[.type] = .name(.catalog)
        catalogDict[.pages] = .reference(pagesRef)

        if let outlineRef {
            catalogDict[.outlines] = .reference(outlineRef)
        }

        if let viewer = document.viewer, viewer != .default {
            catalogDict[.viewerPreferences] = .dictionary(viewerPreferences(viewer))
        }

        state.objectOffsets[catalogObjNum] = buffer.count - state.origin
        writeIndirectObject(catalogObjNum, object: .dictionary(catalogDict), into: &buffer)

        var infoRef: ISO.`32000`.COS.IndirectReference?
        if let info = document.info {
            let infoObjNum = state.nextObjectNumber()
            infoRef = ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: infoObjNum)))

            var infoDict = ISO.`32000`.COS.Dictionary()
            if let title = info.title {
                infoDict[.title] = .string(ISO.`32000`.COS.StringValue(title))
            }
            if let author = info.author {
                infoDict[.author] = .string(ISO.`32000`.COS.StringValue(author))
            }
            if let subject = info.subject {
                infoDict[.subject] = .string(ISO.`32000`.COS.StringValue(subject))
            }
            if let keywords = info.keywords {
                infoDict[.keywords] = .string(ISO.`32000`.COS.StringValue(keywords))
            }
            if let creator = info.creator {
                infoDict[.creator] = .string(ISO.`32000`.COS.StringValue(creator))
            }
            if let producer = info.producer {
                infoDict[.producer] = .string(ISO.`32000`.COS.StringValue(producer))
            }
            if let date = info.creationDate {
                infoDict[.creationDate] = .string(ISO.`32000`.COS.StringValue(date.description))
            }
            if let date = info.modificationDate {
                infoDict[.modDate] = .string(ISO.`32000`.COS.StringValue(date.description))
            }

            state.objectOffsets[infoObjNum] = buffer.count - state.origin
            writeIndirectObject(infoObjNum, object: .dictionary(infoDict), into: &buffer)
        }

        let xrefOffset = buffer.count - state.origin
        writeXref(state: state, into: &buffer)

        writeTrailer(
            size: state.objectCount + 1,
            rootRef: ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: catalogObjNum))),
            infoRef: infoRef,
            xrefOffset: xrefOffset,
            into: &buffer
        )
    }

    public mutating func write(_ document: ISO.`32000`.Document) throws(Error) -> [Byte] {
        var buffer: [Byte] = []
        try write(document, into: &buffer)
        return buffer
    }

    private func writeHeader<Buffer: RangeReplaceableCollection>(
        _ version: ISO.`32000`.Version,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: "\(version.header)\n".utf8.lazy.map(Byte.init(bitPattern:)))
    }

    private func writeIndirectObject<Buffer: RangeReplaceableCollection>(
        _ objectNumber: Int,
        object: ISO.`32000`.COS.Object,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: "\(objectNumber) 0 obj\n".utf8.lazy.map(Byte.init(bitPattern:)))
        ISO.`32000`.COS.serialize(object, into: &buffer)
        buffer.append(contentsOf: "\nendobj\n".utf8.lazy.map(Byte.init(bitPattern:)))
    }

    private func writeXref<Buffer: RangeReplaceableCollection>(
        state: State,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: "xref\n".utf8.lazy.map(Byte.init(bitPattern:)))
        buffer.append(contentsOf: "0 \(state.objectCount + 1)\n".utf8.lazy.map(Byte.init(bitPattern:)))

        buffer.append(contentsOf: "0000000000 65535 f \n".utf8.lazy.map(Byte.init(bitPattern:)))

        let objectNumbers = 1...state.objectCount
        for i in objectNumbers {
            let offset = state.objectOffsets[i] ?? 0
            var offsetStr = Swift::String(offset)
            while offsetStr.count < 10 {
                offsetStr = "0" + offsetStr
            }
            let entry = "\(offsetStr) 00000 n \n"
            buffer.append(contentsOf: entry.utf8.lazy.map(Byte.init(bitPattern:)))
        }
    }

    private func writeOutline<Buffer: RangeReplaceableCollection>(
        _ outline: ISO.`32000`.Outline.Root,
        pageRefs: [ISO.`32000`.COS.IndirectReference],
        state: inout State,
        into buffer: inout Buffer
    ) throws(Error) -> ISO.`32000`.COS.IndirectReference where Buffer.Element == Byte {

        let outlineObjNum = state.nextObjectNumber()
        let outlineRef = ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: outlineObjNum)))

        func itemCount(_ items: [ISO.`32000`.Outline.Item]) -> Int {
            items.reduce(items.count) { total, item in total + itemCount(item.children) }
        }
        let totalItems = itemCount(outline.items)
        var itemObjNums: [Int] = []
        itemObjNums.reserveCapacity(totalItems)
        var allItems: [ISO.`32000`.Outline.Item] = []
        allItems.reserveCapacity(totalItems)

        func assignObjectNumbers(_ items: [ISO.`32000`.Outline.Item]) {
            for item in items {
                let objNum = state.nextObjectNumber()
                itemObjNums.append(objNum)
                allItems.append(item)
                if !item.children.isEmpty {
                    assignObjectNumbers(item.children)
                }
            }
        }
        assignObjectNumbers(outline.items)

        var flatItems: [OutlineFlatItem] = []
        flatItems.reserveCapacity(totalItems)
        var currentIndex = 0

        func buildFlatList(_ items: [ISO.`32000`.Outline.Item], parentObjNum: Int) {

            var siblingObjNums: [Int] = []
            siblingObjNums.reserveCapacity(items.count)
            var tempIndex = currentIndex
            for item in items {
                siblingObjNums.append(itemObjNums[tempIndex])
                tempIndex += 1
                tempIndex += countDescendants(item)
            }

            for (i, item) in items.enumerated() {
                let myObjNum = itemObjNums[currentIndex]
                currentIndex += 1

                let prevObjNum = i > 0 ? siblingObjNums[i - 1] : nil
                let nextObjNum = i < items.index(before: items.endIndex) ? siblingObjNums[i + 1] : nil

                var firstChildObjNum: Int? = nil
                var lastChildObjNum: Int? = nil
                if !item.children.isEmpty {
                    firstChildObjNum = itemObjNums[currentIndex]

                    var lastChildIndex = currentIndex
                    for (j, child) in item.children.enumerated() {
                        if j == item.children.index(before: item.children.endIndex) {
                            lastChildObjNum = itemObjNums[lastChildIndex]
                        }
                        lastChildIndex += 1
                        lastChildIndex += countDescendants(child)
                    }
                }

                flatItems.append(
                    OutlineFlatItem(
                        item: item,
                        objNum: myObjNum,
                        parentObjNum: parentObjNum,
                        prevObjNum: prevObjNum,
                        nextObjNum: nextObjNum,
                        firstChildObjNum: firstChildObjNum,
                        lastChildObjNum: lastChildObjNum
                    )
                )

                if !item.children.isEmpty {
                    buildFlatList(item.children, parentObjNum: myObjNum)
                }
            }
        }

        func countDescendants(_ item: ISO.`32000`.Outline.Item) -> Int {
            var count = 0
            for child in item.children {
                count += 1
                count += countDescendants(child)
            }
            return count
        }

        buildFlatList(outline.items, parentObjNum: outlineObjNum)

        var outlineDict = ISO.`32000`.COS.Dictionary()
        outlineDict[.type] = .name(.outlines)

        if !outline.items.isEmpty {
            outlineDict[.first] = .reference(
                ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: itemObjNums[0])))
            )

            var lastTopLevelIndex = 0
            for (i, item) in outline.items.enumerated() {
                if i == outline.items.index(before: outline.items.endIndex) {
                    break
                }
                lastTopLevelIndex += 1
                lastTopLevelIndex += countDescendants(item)
            }
            outlineDict[.last] = .reference(
                ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: itemObjNums[lastTopLevelIndex])))
            )
        }

        outlineDict[.count] = .integer(Int64(outline.count))

        state.objectOffsets[outlineObjNum] = buffer.count - state.origin
        writeIndirectObject(outlineObjNum, object: .dictionary(outlineDict), into: &buffer)

        for fi in flatItems {
            var itemDict = ISO.`32000`.COS.Dictionary()
            itemDict[.title] = .string(ISO.`32000`.COS.StringValue(fi.item.title))
            itemDict[.parent] = .reference(
                ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: fi.parentObjNum)))
            )

            if let prev = fi.prevObjNum {
                itemDict[.prev] = .reference(ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: prev))))
            }
            if let next = fi.nextObjNum {
                itemDict[.next] = .reference(ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: next))))
            }
            if let first = fi.firstChildObjNum {
                itemDict[.first] = .reference(ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: first))))
            }
            if let last = fi.lastChildObjNum {
                itemDict[.last] = .reference(ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: last))))
            }

            if !fi.item.children.isEmpty {
                let descendantCount = fi.item.children.reduce(0) { $0 + $1.visibleDescendantCount }
                let countValue = fi.item.isOpen ? descendantCount : -descendantCount
                itemDict[.count] = .integer(Int64(countValue))
            }

            if let target = fi.item.target {
                switch target {
                case .destination(let destination):
                    itemDict[.dest] = try serializeDestination(destination, pageRefs: pageRefs)

                case .uri(let action):
                    var actionDict = ISO.`32000`.COS.Dictionary()
                    actionDict[.s] = .name(.uri)
                    actionDict[.uri] = .string(ISO.`32000`.COS.StringValue(action.uri.value))
                    if action.isMap {
                        actionDict[.isMap] = .boolean(true)
                    }
                    itemDict[.a] = .dictionary(actionDict)

                case .named(let action):
                    var actionDict = ISO.`32000`.COS.Dictionary()
                    actionDict[.s] = .name(.named)
                    actionDict[.n] = .name(Self.name(action.name))
                    itemDict[.a] = .dictionary(actionDict)

                case .javaScript(let action):
                    var actionDict = ISO.`32000`.COS.Dictionary()
                    actionDict[.s] = .name(.javaScript)
                    actionDict[.js] = .string(ISO.`32000`.COS.StringValue(action.script))
                    itemDict[.a] = .dictionary(actionDict)
                }
            }

            if let color = fi.item.color {
                itemDict[.c] = .array([.real(color.r), .real(color.g), .real(color.b)])
            }

            if !fi.item.flags.isEmpty {
                // swift-linter:disable:next raw value access
                // REASON: The PDF entry holds this option set's bits as an integer (ISO 32000 table entry /F or /Flags); the bits are the option set's own representation.
                itemDict[.f] = .integer(Int64(fi.item.flags.rawValue))
            }

            state.objectOffsets[fi.objNum] = buffer.count - state.origin
            writeIndirectObject(fi.objNum, object: .dictionary(itemDict), into: &buffer)
        }

        return outlineRef
    }

    private static func resources(of page: ISO.`32000`.Page) -> ISO.`32000`.Resources {
        var resources = page.resources
        for content in page.contents {
            for font in content.fontsUsed where resources.fonts[font.resourceName] == nil {
                resources.addFont(font)
            }
            for image in content.imagesUsed where resources.xObjects[image.resourceName] == nil {
                resources.addImage(image)
            }
        }
        return resources
    }

    private func viewerPreferences(_ viewer: ISO.`32000`.Viewer) -> ISO.`32000`.COS.Dictionary {
        let defaults = ISO.`32000`.Viewer.default
        var dict = ISO.`32000`.COS.Dictionary()
        let flags: [(ISO.`32000`.COS.Name, Bool, Bool)] = [
            (.hideToolbar, viewer.hideToolbar, defaults.hideToolbar),
            (.hideMenubar, viewer.hideMenubar, defaults.hideMenubar),
            (.hideWindowUI, viewer.hideWindowUI, defaults.hideWindowUI),
            (.fitWindow, viewer.fitWindow, defaults.fitWindow),
            (.centerWindow, viewer.centerWindow, defaults.centerWindow),
            (.displayDocTitle, viewer.displayDocTitle, defaults.displayDocTitle),
        ]
        for (key, value, fallback) in flags where value != fallback {
            dict[key] = .boolean(value)
        }
        func put<Value: RawRepresentable & Equatable>(_ key: ISO.`32000`.COS.Name, _ value: Value, _ fallback: Value)
        where Value.RawValue == String {
            if value != fallback {
                dict[key] = .name(Self.name(value))
            }
        }
        put(.nonFullScreenPageMode, viewer.nonFullScreenPageMode, defaults.nonFullScreenPageMode)
        put(.direction, viewer.direction, defaults.direction)
        put(.viewArea, viewer.view.area, defaults.view.area)
        put(.viewClip, viewer.view.clip, defaults.view.clip)
        put(.printArea, viewer.print.area, defaults.print.area)
        put(.printClip, viewer.print.clip, defaults.print.clip)
        put(.printScaling, viewer.print.scaling, defaults.print.scaling)
        if let duplex = viewer.print.duplex {
            dict[.duplex] = .name(Self.name(duplex))
        }
        if let pickTray = viewer.print.pickTrayByPDFSize {
            dict[.pickTrayByPDFSize] = .boolean(pickTray)
        }
        if let ranges = viewer.print.pageRange, !ranges.isEmpty {
            dict[.printPageRange] = .array(
                ranges.flatMap { [.integer(Int64($0.first)), .integer(Int64($0.last))] }
            )
        }
        if let copies = viewer.print.numCopies {
            dict[.numCopies] = .integer(Int64(copies))
        }
        if !viewer.enforce.isEmpty {
            dict[.enforce] = .array(viewer.enforce.map { .name(Self.name($0)) })
        }
        return dict
    }

    private static func reference(
        toPage index: Int,
        in pageRefs: [ISO.`32000`.COS.IndirectReference]
    ) throws(Error) -> ISO.`32000`.COS.IndirectReference {
        guard pageRefs.indices.contains(index) else {
            throw .pageOutOfRange(index: index, pageCount: pageRefs.count)
        }
        return pageRefs[index]
    }

    private static func name(given rawValue: String) throws(Error) -> ISO.`32000`.COS.Name {
        do throws(ISO.`32000`.COS.Name.Error) {
            return try ISO.`32000`.COS.Name(rawValue)
        } catch {
            throw .invalidName(rawValue)
        }
    }

    private static func object(_ color: ISO.`32000`.Annotation.Color) -> ISO.`32000`.COS.Object {
        switch color {
        case .transparent:
            return .array([])

        case .gray(let gray):
            return .array([.real(gray)])

        case .rgb(let red, let green, let blue):
            return .array([.real(red), .real(green), .real(blue)])

        case .cmyk(let cyan, let magenta, let yellow, let black):
            return .array([.real(cyan), .real(magenta), .real(yellow), .real(black)])
        }
    }

    private func writeAppearance<Buffer: RangeReplaceableCollection>(
        _ appearance: ISO.`32000`.`12`.`5`.Appearance,
        rect: ISO.`32000`.UserSpace.Rectangle,
        state: inout State,
        into buffer: inout Buffer
    ) throws(Error) -> ISO.`32000`.COS.Object where Buffer.Element == Byte {
        var dictionary = ISO.`32000`.COS.Dictionary()
        dictionary[.n] = try writeAppearance(appearance.normal, rect: rect, state: &state, into: &buffer)
        if let rollover = appearance.rollover {
            dictionary[.r] = try writeAppearance(rollover, rect: rect, state: &state, into: &buffer)
        }
        if let down = appearance.down {
            dictionary[.d] = try writeAppearance(down, rect: rect, state: &state, into: &buffer)
        }
        return .dictionary(dictionary)
    }

    private func writeAppearance<Buffer: RangeReplaceableCollection>(
        _ entry: ISO.`32000`.`12`.`5`.Appearance.Entry,
        rect: ISO.`32000`.UserSpace.Rectangle,
        state: inout State,
        into buffer: inout Buffer
    ) throws(Error) -> ISO.`32000`.COS.Object where Buffer.Element == Byte {
        switch entry {
        case .stream(let content):
            return writeAppearanceStream(content, rect: rect, state: &state, into: &buffer)

        case .subdictionary(let streams):
            var dictionary = ISO.`32000`.COS.Dictionary()
            for (key, content) in streams.sorted(by: { $0.key < $1.key }) {
                let name = try Self.name(given: key)
                dictionary[name] = writeAppearanceStream(
                    content,
                    rect: rect,
                    state: &state,
                    into: &buffer
                )
            }
            return .dictionary(dictionary)
        }
    }

    private func writeAppearanceStream<Buffer: RangeReplaceableCollection>(
        _ content: String,
        rect: ISO.`32000`.UserSpace.Rectangle,
        state: inout State,
        into buffer: inout Buffer
    ) -> ISO.`32000`.COS.Object where Buffer.Element == Byte {
        let objectNumber = state.nextObjectNumber()

        var dictionary = ISO.`32000`.COS.Dictionary()
        dictionary[.type] = .name(.xObject)
        dictionary[.subtype] = .name(.form)
        dictionary[.bBox] = .array([
            .real(0),
            .real(0),
            .real(rect.urx.underlying - rect.llx.underlying),
            .real(rect.ury.underlying - rect.lly.underlying),
        ])

        let stream = ISO.`32000`.COS.Stream(
            dictionary: dictionary,
            data: content.utf8.map(Byte.init(bitPattern:))
        )
        state.objectOffsets[objectNumber] = buffer.count - state.origin
        writeIndirectObject(objectNumber, object: .stream(stream), into: &buffer)
        return .reference(ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: objectNumber))))
    }

    private static func name<Value: RawRepresentable>(_ value: Value) -> ISO.`32000`.COS.Name
    where Value.RawValue == String {
        // swift-linter:disable:next raw value access
        // REASON: Every enum this helper takes is a PDF name table whose raw value is the name as ISO 32000 spells it; the helper is where that spelling becomes a COS name.
        name(value.rawValue)
    }

    private static func name(_ rawValue: String) -> ISO.`32000`.COS.Name {
        do throws(ISO.`32000`.COS.Name.Error) {
            return try ISO.`32000`.COS.Name(rawValue)
        } catch {
            preconditionFailure("A viewer preference or named action raw value is a valid PDF name: \(error)")
        }
    }

    private func serializeDestination(
        _ dest: ISO.`32000`.Destination,
        pageRefs: [ISO.`32000`.COS.IndirectReference]
    ) throws(Error) -> ISO.`32000`.COS.Object {
        switch dest {
        case .xyz(let page, let left, let top, let zoom):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.xyz),
                left.map { .real($0.underlying) } ?? .null,
                top.map { .real($0.underlying) } ?? .null,
                zoom.map { .real($0) } ?? .null,
            ])

        case .fit(let page):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([.reference(pageRef), .name(.fit)])

        case .fitH(let page, let top):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.fitH),
                top.map { .real($0.underlying) } ?? .null,
            ])

        case .fitV(let page, let left):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.fitV),
                left.map { .real($0.underlying) } ?? .null,
            ])

        case .fitR(let page, let left, let bottom, let right, let top):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.fitR),
                .real(left.underlying),
                .real(bottom.underlying),
                .real(right.underlying),
                .real(top.underlying),
            ])

        case .fitB(let page):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([.reference(pageRef), .name(.fitB)])

        case .fitBH(let page, let top):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.fitBH),
                top.map { .real($0.underlying) } ?? .null,
            ])

        case .fitBV(let page, let left):
            let pageRef = try Self.reference(toPage: page, in: pageRefs)
            return .array([
                .reference(pageRef),
                .name(.fitBV),
                left.map { .real($0.underlying) } ?? .null,
            ])

        case .named(let name):
            return .string(ISO.`32000`.COS.StringValue(name))
        }
    }

    private func writeTrailer<Buffer: RangeReplaceableCollection>(
        size: Int,
        rootRef: ISO.`32000`.COS.IndirectReference,
        infoRef: ISO.`32000`.COS.IndirectReference?,
        xrefOffset: Int,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: "trailer\n".utf8.lazy.map(Byte.init(bitPattern:)))

        var trailerDict = ISO.`32000`.COS.Dictionary()
        trailerDict[.size] = .integer(Int64(size))
        trailerDict[.root] = .reference(rootRef)

        if let info = infoRef {
            trailerDict[.info] = .reference(info)
        }

        ISO.`32000`.COS.Dictionary.serialize(trailerDict, into: &buffer)

        buffer.append(contentsOf: "\nstartxref\n".utf8.lazy.map(Byte.init(bitPattern:)))
        buffer.append(contentsOf: "\(xrefOffset)\n".utf8.lazy.map(Byte.init(bitPattern:)))
        buffer.append(contentsOf: "%%EOF\n".utf8.lazy.map(Byte.init(bitPattern:)))
    }

    private mutating func writeEmbeddedCompositeFont<Buffer: RangeReplaceableCollection>(
        font: ISO.`32000`.Font,
        embedded: ISO.`32000`.Font.Embedded,
        glyphs usedGlyphs: Set<UInt16>,
        state: inout State,
        into buffer: inout Buffer
    ) -> ISO.`32000`.COS.IndirectReference where Buffer.Element == Byte {

        var program = embedded.data
        var renumbering: [UInt16: UInt16]?
        let subsetter = ISO.`1449622`.FontSubsetter(fontFile: embedded.fontFile)
        do throws(ISO.`1449622`.FontSubsetter.SubsetError) {
            let subset = try subsetter.subset(glyphs: usedGlyphs)
            program = subset.data
            renumbering = subset.renumbering
        } catch {
        }

        func stream(
            _ data: [Byte],
            dictionary: ISO.`32000`.COS.Dictionary = ISO.`32000`.COS.Dictionary(),
            state: inout State,
            into buffer: inout Buffer
        ) -> ISO.`32000`.COS.IndirectReference {
            let objNum = state.nextObjectNumber()
            var data = data
            var dictionary = dictionary
            if let compress = compression {
                var compressed: [Byte] = []
                compress.compress(data, into: &compressed)
                if compressed.count < data.count {
                    data = compressed
                    dictionary[.filter] = .name(.flateDecode)
                }
            }
            state.objectOffsets[objNum] = buffer.count - state.origin
            writeIndirectObject(
                objNum,
                object: .stream(ISO.`32000`.COS.Stream(dictionary: dictionary, data: data)),
                into: &buffer
            )
            return ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: objNum)))
        }

        var fontFileDict = ISO.`32000`.COS.Dictionary()
        fontFileDict[.length1] = .integer(Int64(program.count))
        let fontFileRef = stream(program, dictionary: fontFileDict, state: &state, into: &buffer)

        let descriptorObjNum = state.nextObjectNumber()
        let descriptorRef = ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: descriptorObjNum)))

        let descriptor = embedded.descriptor(fontName: font.baseFontName)
        var descriptorDict = ISO.`32000`.COS.Dictionary()
        descriptorDict[.type] = .name(.fontDescriptor)
        descriptorDict[.fontName] = .name(font.baseFontName)
        // swift-linter:disable:next raw value access
        // REASON: The PDF entry holds this option set's bits as an integer (ISO 32000 table entry /F or /Flags); the bits are the option set's own representation.
        descriptorDict[.fontFlags] = .integer(Int64(descriptor.flags.rawValue))
        descriptorDict[.fontBBox] = .array([
            .integer(Int64(descriptor.fontBBox.llx)),
            .integer(Int64(descriptor.fontBBox.lly)),
            .integer(Int64(descriptor.fontBBox.urx)),
            .integer(Int64(descriptor.fontBBox.ury)),
        ])
        descriptorDict[.italicAngle] = .real(descriptor.italicAngle)
        descriptorDict[.ascent] = .integer(Int64(descriptor.ascent.underlying))
        descriptorDict[.descent] = .integer(Int64(descriptor.descent.underlying))
        descriptorDict[.capHeight] = .integer(Int64(descriptor.capHeight.underlying))
        descriptorDict[.stemV] = .integer(Int64(descriptor.stemV.underlying))
        descriptorDict[.fontFile2] = .reference(fontFileRef)

        state.objectOffsets[descriptorObjNum] = buffer.count - state.origin
        writeIndirectObject(descriptorObjNum, object: .dictionary(descriptorDict), into: &buffer)

        let glyphs = usedGlyphs.sorted()

        var cidToGID: ISO.`32000`.COS.Object = .name(.identity)
        if let renumbering {
            var map = [Byte](repeating: Byte(bitPattern: 0), count: 2 * (Int(glyphs.last ?? 0) + 1))
            for (old, new) in renumbering where Int(old) * 2 + 1 < map.count {
                map[Int(old) * 2] = Byte(UInt8(truncatingIfNeeded: new >> 8))
                map[Int(old) * 2 + 1] = Byte(UInt8(truncatingIfNeeded: new))
            }
            cidToGID = .reference(stream(map, state: &state, into: &buffer))
        }

        let unitsPerEm = max(Int64(embedded.fontFile.head.unitsPerEm), 1)
        var widths: [ISO.`32000`.COS.Object] = []
        widths.reserveCapacity(glyphs.count * 2)
        for glyph in glyphs {
            let advance = Int64(embedded.fontFile.hmtx.advanceWidth(for: glyph))
            widths.append(.integer(Int64(glyph)))
            widths.append(.array([.integer(advance * 1000 / unitsPerEm)]))
        }

        let cidFontObjNum = state.nextObjectNumber()
        let cidFontRef = ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: cidFontObjNum)))
        var cidFontDict = ISO.`32000`.COS.Dictionary()
        cidFontDict[.type] = .name(.font)
        cidFontDict[.subtype] = .name(.cidFontType2)
        cidFontDict[.baseFont] = .name(font.baseFontName)
        var systemInfo = ISO.`32000`.COS.Dictionary()
        systemInfo[.registry] = .string(ISO.`32000`.COS.StringValue("Adobe"))
        systemInfo[.ordering] = .string(ISO.`32000`.COS.StringValue("Identity"))
        systemInfo[.supplement] = .integer(0)
        cidFontDict[.cidSystemInfo] = .dictionary(systemInfo)
        cidFontDict[.fontDescriptor] = .reference(descriptorRef)
        cidFontDict[.defaultWidth] = .integer(1000)
        cidFontDict[.cidWidths] = .array(widths)
        cidFontDict[.cidToGIDMap] = cidToGID
        state.objectOffsets[cidFontObjNum] = buffer.count - state.origin
        writeIndirectObject(cidFontObjNum, object: .dictionary(cidFontDict), into: &buffer)

        let toUnicodeRef = stream(
            toUnicodeCMap(glyphs: usedGlyphs, embedded: embedded),
            state: &state,
            into: &buffer
        )

        let fontObjNum = state.nextObjectNumber()
        let fontRef = ISO.`32000`.COS.IndirectReference(objectNumber: Ordinal(UInt(clamping: fontObjNum)))
        var fontDict = ISO.`32000`.COS.Dictionary()
        fontDict[.type] = .name(.font)
        fontDict[.subtype] = .name(.type0)
        fontDict[.baseFont] = .name(font.baseFontName)
        fontDict[.encoding] = .name(.identityH)
        fontDict[.descendantFonts] = .array([.reference(cidFontRef)])
        fontDict[.toUnicode] = .reference(toUnicodeRef)
        state.objectOffsets[fontObjNum] = buffer.count - state.origin
        writeIndirectObject(fontObjNum, object: .dictionary(fontDict), into: &buffer)

        return fontRef
    }

    private func toUnicodeCMap(glyphs: Set<UInt16>, embedded: ISO.`32000`.Font.Embedded) -> [Byte] {
        var scalarOfGlyph: [UInt16: UInt32] = [:]
        for (scalar, glyph) in embedded.fontFile.cmap.unicodeMapping where glyphs.contains(glyph) {
            if let known = scalarOfGlyph[glyph], known <= scalar { continue }
            scalarOfGlyph[glyph] = scalar
        }

        func hex(_ value: UInt16) -> String {
            let digits = String(value, radix: 16, uppercase: true)
            return String(repeating: "0", count: 4 - digits.count) + digits
        }

        var cmap = ""
        cmap += "/CIDInit /ProcSet findresource begin\n"
        cmap += "12 dict begin\n"
        cmap += "begincmap\n"
        cmap += "/CIDSystemInfo << /Registry (Adobe) /Ordering (UCS) /Supplement 0 >> def\n"
        cmap += "/CMapName /Adobe-Identity-UCS def\n"
        cmap += "/CMapType 2 def\n"
        cmap += "1 begincodespacerange\n"
        cmap += "<0000> <FFFF>\n"
        cmap += "endcodespacerange\n"

        let mappings = scalarOfGlyph.sorted(by: { $0.key < $1.key })
        for groupStart in stride(from: 0, to: mappings.count, by: Self.maxEntriesPerBFCharGroup) {
            let group = mappings[groupStart..<min(groupStart + Self.maxEntriesPerBFCharGroup, mappings.count)]
            cmap += "\(group.count) beginbfchar\n"
            for (glyph, scalar) in group {
                let units = Array(String(Unicode.Scalar(scalar) ?? "\u{FFFD}").utf16)
                cmap += "<\(hex(glyph))> <"
                for unit in units {
                    cmap += hex(unit)
                }
                cmap += ">\n"
            }
            cmap += "endbfchar\n"
        }

        cmap += "endcmap\n"
        cmap += "CMapName currentdict /CMap defineresource pop\n"
        cmap += "end\n"
        cmap += "end\n"

        return cmap.utf8.map(Byte.init(bitPattern:))
    }

    private static let maxEntriesPerBFCharGroup = 100
}

extension ISO.`32000`.Writer.State {
    mutating func nextObjectNumber() -> Int {
        objectCount += 1
        return objectCount
    }
}
