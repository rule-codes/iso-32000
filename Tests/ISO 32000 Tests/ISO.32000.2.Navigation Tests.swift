import Byte
import Cardinal
import Geometry
import ISO
import ISO_32000
import ISO_32000_12_Interactive_features
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import Ordinal
import Testing

@Suite
struct `ISO.32000.2.Navigation Tests` {

    typealias Measurement = ISO.`32000`.`2`.Measurement
    typealias Geospatial = ISO.`32000`.`2`.Geospatial

    static let two = Ordinal(UInt(2))

    static func rect(_ side: Double) -> ISO.`32000`.`2`.UserSpace.Rectangle {
        .init(x: .quantized(0), y: .quantized(0), width: .quantized(side), height: .quantized(side))
    }

    @Test
    func `A page box that is not stated is the box outside it`() {
        var page = ISO.`32000`.`2`.Page(mediaBox: Self.rect(100))
        #expect(page.width == .quantized(100) && page.height == .quantized(100))
        #expect(page.effectiveCropBox == page.mediaBox)
        #expect(page.effectiveBleedBox == page.mediaBox)
        #expect(page.effectiveTrimBox == page.mediaBox)
        #expect(page.effectiveArtBox == page.mediaBox)
        page.cropBox = Self.rect(90)
        #expect(page.effectiveArtBox == Self.rect(90))
        page.bleedBox = Self.rect(80)
        page.trimBox = Self.rect(70)
        page.artBox = Self.rect(60)
        #expect(page.effectiveBleedBox == Self.rect(80))
        #expect(page.effectiveTrimBox == Self.rect(70))
        #expect(page.effectiveArtBox == Self.rect(60))
    }

    @Test
    func `An added image is a resource under its name`() throws {
        let image = try ISO.`32000`.`2`.Image(
            jpeg: [0xFF, 0xD8, 0xFF, 0xC0, 0x00, 0x11, 0x08, 0x00, 0x01, 0x00, 0x01, 0x03, 0x00, 0x00, 0x00]
                .map { (value: UInt8) in Byte(bitPattern: value) }
        )
        var resources = ISO.`32000`.`2`.Resources()
        let name = resources.addImage(image)
        #expect(name == image.resourceName)
        #expect(resources.xObjects[name] == image)
    }

    @Test
    func `A measure keeps its units and formats`() {
        let format = Measurement.Format(
            unitLabel: "mm",
            conversionFactor: 2,
            precision: Cardinal(UInt(100)),
            thousandsSeparator: "t",
            decimalSeparator: "d",
            prefixSeparator: "p",
            suffixSeparator: "s"
        )
        #expect(format.unitLabel == "mm" && format.conversionFactor == 2 && format.precision == 100)
        #expect(format.thousandsSeparator == "t" && format.decimalSeparator == "d")
        #expect(format.prefixSeparator == "p" && format.suffixSeparator == "s")
        let origin = Measurement.Measure.Rectilinear.Origin(x: 1, y: 2)
        #expect(origin.x == 1 && origin.y == 2)
        let rectilinear = Measurement.Measure.Rectilinear(
            scaleRatio: "1:2",
            x: [format],
            distance: [format],
            area: [format],
            origin: origin,
            cyx: 3
        )
        #expect(rectilinear.scaleRatio == "1:2" && rectilinear.x == [format])
        #expect(rectilinear.distance == [format] && rectilinear.area == [format])
        #expect(rectilinear.origin == origin && rectilinear.cyx == 3)
        let measure = Measurement.Measure(content: .rectilinear(rectilinear))
        #expect(measure.content == .rectilinear(rectilinear))
        let viewport = Measurement.Viewport(bbox: Self.rect(10), name: "v", measure: measure, ptData: Self.two)
        #expect(viewport.bbox == Self.rect(10) && viewport.name == "v")
        #expect(viewport.measure == measure && viewport.ptData == 2)
    }

    @Test
    func `A geospatial measure keeps its systems and points`() {
        let geographic = Geospatial.Geographic(reference: .epsg(4326))
        let projected = Geospatial.Projected(reference: .wkt("w"))
        #expect(geographic.reference == .epsg(4326) && projected.reference == .wkt("w"))
        let units = Geospatial.Measure.PreferredDisplayUnits(linear: .km, area: .ha, angular: .grd)
        #expect(units.linear == .km && units.area == .ha && units.angular == .grd)
        let measure = Geospatial.Measure(
            bounds: [0],
            gcs: .geographic(geographic),
            dcs: .projected(projected),
            pdu: units,
            gpts: [1],
            lpts: [2],
            pcsm: [3]
        )
        #expect(measure.bounds == [0] && measure.gpts == [1] && measure.lpts == [2] && measure.pcsm == [3])
        #expect(measure.gcs == .geographic(geographic) && measure.dcs == .projected(projected))
        #expect(measure.pdu == units)
        #expect(Measurement.Measure.Geospatial(geoMeasure: measure).geoMeasure == measure)
        let points = Geospatial.Points(names: [], xpts: [[.number(1)]])
        #expect(points.names.isEmpty && points.xpts == [[.number(1)]])
    }

    @Test
    func `A label, a page range and an article keep their pages`() {
        let label = ISO.`32000`.`2`.Label.Entry(prefix: "A-", start: Cardinal(UInt(3)))
        #expect(label.prefix == "A-" && label.start == 3 && label.style == nil)
        let range = ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.PageRange(first: Ordinal(UInt(1)), last: Self.two)
        #expect(range.first == 1 && range.last == 2)
        let single = ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.PageRange(page: Self.two)
        #expect(single.first == 2 && single.last == 2)
        let bead = ISO.`32000`.`2`.Article.Bead(pageIndex: Self.two, rect: Self.rect(5))
        #expect(bead.pageIndex == 2 && bead.rect == Self.rect(5))
        let info = ISO.`32000`.`2`.Article.Info(title: "t", author: "a", subject: "s", keywords: "k")
        #expect(info.title == "t" && info.author == "a" && info.subject == "s" && info.keywords == "k")
        let thread = ISO.`32000`.`2`.Article.Thread(beads: [bead], info: info)
        #expect(thread.beads.count == 1 && thread.info == info)
    }

    @Test
    func `A transition, a node and a collection keep their settings`() {
        typealias Direction = ISO.`32000`.`2`.Transition.Direction
        let directions: [Direction] = [.leftToRight, .bottomToTop, .rightToLeft, .topToBottom, .diagonal, .none]
        #expect(directions.map(\.degrees) == [0, 90, 180, 270, 315, nil])
        let effect = ISO.`32000`.`2`.Transition.Effect(style: .replace, duration: 2, scale: 3, opaque: true)
        #expect(effect.duration == 2 && effect.scale == 3 && effect.opaque == true)
        let next = ISO.`32000`.`2`.Action.GoTo(destination: .fit(page: 1))
        let previous = ISO.`32000`.`2`.Action.GoTo(destination: .fit(page: 0))
        let node = ISO.`32000`.`2`.Navigation.Node(nextAction: next, previousAction: previous, duration: 4)
        #expect(node.nextAction?.destination == .fit(page: 1))
        #expect(node.previousAction?.destination == .fit(page: 0))
        #expect(node.duration == 4)
        let sort = ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.CollectionSort(fields: ["f"], ascending: [false])
        #expect(sort.fields == ["f"] && sort.ascending == [false])
        let collection = ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.Collection(initialDocument: "d", sort: sort)
        #expect(collection.initialDocument == "d" && collection.sort?.fields == ["f"])
    }

    @Test
    func `Headings nest into an outline by their level`() {
        let top = ISO.`32000`.`2`.UserSpace.Y.quantized(10)
        let root = ISO.`32000`.`2`.Outline.build(from: [
            (level: 1, title: "a", pageIndex: 0, yPosition: top),
            (level: 2, title: "b", pageIndex: 0, yPosition: top),
            (level: 3, title: "c", pageIndex: 1, yPosition: top),
            (level: 1, title: "d", pageIndex: 1, yPosition: top),
        ])
        #expect(root.items.map(\.title) == ["a", "d"])
        #expect(root.items.first?.children.map(\.title) == ["b"])
        #expect(root.items.first?.children.first?.children.map(\.title) == ["c"])
        #expect(root.items.first?.isOpen == true)
        #expect(root.items.first?.children.first?.isOpen == false)
        #expect(ISO.`32000`.`2`.Outline.build(from: []).items.isEmpty)
    }

    @Test
    func `A destination names its page unless it is named`() throws {
        let y = ISO.`32000`.`2`.UserSpace.Y.quantized(1)
        let x = ISO.`32000`.`2`.UserSpace.X.quantized(1)
        let destinations: [ISO.`32000`.`2`.Destination] = [
            .xyz(page: 0, left: x, top: y, zoom: 2),
            .fit(page: 0),
            .fitH(page: 0, top: y),
            .fitV(page: 0, left: x),
            .fitR(page: 0, left: x, bottom: y, right: x, top: y),
            .fitB(page: 0),
            .fitBH(page: 0, top: y),
            .fitBV(page: 0, left: x),
        ]
        #expect(destinations.map(\.pageIndex) == Array(repeating: 0, count: 8))
        #expect(ISO.`32000`.`2`.Destination.named("n").pageIndex == nil)
        let document = ISO.`32000`.`2`.Document(
            pages: [.empty()],
            outline: .init(
                items: (destinations + [.named("n")]).map { .init(title: "t", destination: $0) }
            )
        )
        let written = String(decoding: try [Byte](document).map(\.underlying), as: UTF8.self)
        for name in ["/XYZ", "/Fit ", "/FitH", "/FitV", "/FitR", "/FitB ", "/FitBH", "/FitBV", "(n)"] {
            #expect(written.contains(name) || written.contains(name.trimmingSuffix(" ") + "]"))
        }
    }

    @Test
    func `The viewer preferences reach the catalogue`() throws {
        var viewer = ISO.`32000`.`2`.Viewer()
        viewer.print.duplex = .simplex
        viewer.print.pickTrayByPDFSize = true
        viewer.print.pageRange = [.init(page: Ordinal(UInt(1)))]
        viewer.print.numCopies = 2
        viewer.enforce = [.printScaling]
        let document = ISO.`32000`.`2`.Document(pages: [.empty()], viewer: viewer)
        let written = String(decoding: try [Byte](document).map(\.underlying), as: UTF8.self)
        for name in ["/Duplex", "/Simplex", "/PickTrayByPDFSize", "/PrintPageRange", "/NumCopies 2", "/Enforce"] {
            #expect(written.contains(name))
        }
    }
}

extension String {
    fileprivate func trimmingSuffix(_ suffix: String) -> String {
        hasSuffix(suffix) ? String(dropLast(suffix.count)) : self
    }
}
