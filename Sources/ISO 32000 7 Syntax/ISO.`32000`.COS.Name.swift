public import ASCII
public import Binary
import Formatter
import IEEE_754
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_Annex_D
import Standard_Library_Extensions

extension ISO.`32000`.CarouselObjectSystem {

    public struct Name: Sendable, Hashable {

        public let rawValue: String

        @usableFromInline
        init(
            __unchecked: Void,
            rawValue: String
        ) {
            self.rawValue = rawValue
        }

        public init(_ rawValue: String) throws(Error) {
            guard !rawValue.isEmpty else {
                throw .empty
            }

            guard rawValue.utf8.count <= Limits.maxLength else {
                throw .tooLong(rawValue.utf8.count)
            }

            for byte in rawValue.utf8 {
                if byte == 0x00 {
                    throw .containsNullByte
                }
                if ASCII.Classification.isWhitespace(byte) {
                    throw .containsWhitespace
                }
            }

            // swift-linter:disable:next unchecked call site
            // REASON: This is the validating init: every check above has passed, and it is the one place that builds a name from its spelling.
            self.init(__unchecked: (), rawValue: rawValue)
        }
    }
}

#if !hasFeature(Embedded)
    extension ISO.`32000`.COS.Name: Codable {}
#endif

extension ISO.`32000`.COS.Name {
    @inlinable
    public static var f1: Self {
        .init(
            __unchecked: (),
            rawValue: "F1"
        )
    }

    @inlinable
    public static var f2: Self {
        .init(
            __unchecked: (),
            rawValue: "F2"
        )
    }
    @inlinable
    public static var f3: Self {
        .init(
            __unchecked: (),
            rawValue: "F3"
        )
    }
    @inlinable
    public static var f4: Self {
        .init(
            __unchecked: (),
            rawValue: "F4"
        )
    }
    @inlinable
    public static var f5: Self {
        .init(
            __unchecked: (),
            rawValue: "F5"
        )
    }
    @inlinable
    public static var f6: Self {
        .init(
            __unchecked: (),
            rawValue: "F6"
        )
    }
    @inlinable
    public static var f7: Self {
        .init(
            __unchecked: (),
            rawValue: "F7"
        )
    }
    @inlinable
    public static var f8: Self {
        .init(
            __unchecked: (),
            rawValue: "F8"
        )
    }
    @inlinable
    public static var f9: Self {
        .init(
            __unchecked: (),
            rawValue: "F9"
        )
    }
    @inlinable
    public static var f10: Self {
        .init(
            __unchecked: (),
            rawValue: "F10"
        )
    }
    @inlinable
    public static var f11: Self {
        .init(
            __unchecked: (),
            rawValue: "F11"
        )
    }
    @inlinable
    public static var f12: Self {
        .init(
            __unchecked: (),
            rawValue: "F12"
        )
    }
    @inlinable
    public static var f13: Self {
        .init(
            __unchecked: (),
            rawValue: "F13"
        )
    }
    @inlinable
    public static var f14: Self {
        .init(
            __unchecked: (),
            rawValue: "F14"
        )
    }
}

extension ISO.`32000`.COS.Name: CustomStringConvertible {
    public var description: String {
        "/\(rawValue)"
    }
}

extension ISO.`32000`.COS.Name {

    public static let type = Self(__unchecked: (), rawValue: "Type")
    public static let catalog = Self(__unchecked: (), rawValue: "Catalog")
    public static let pages = Self(__unchecked: (), rawValue: "Pages")
    public static let page = Self(__unchecked: (), rawValue: "Page")
    public static let outlines = Self(__unchecked: (), rawValue: "Outlines")

    public static let first = Self(__unchecked: (), rawValue: "First")
    public static let last = Self(__unchecked: (), rawValue: "Last")
    public static let next = Self(__unchecked: (), rawValue: "Next")
    public static let prev = Self(__unchecked: (), rawValue: "Prev")
    public static let dest = Self(__unchecked: (), rawValue: "Dest")

    public static let xyz = Self(__unchecked: (), rawValue: "XYZ")
    public static let fit = Self(__unchecked: (), rawValue: "Fit")
    public static let fitH = Self(__unchecked: (), rawValue: "FitH")
    public static let fitV = Self(__unchecked: (), rawValue: "FitV")
    public static let fitR = Self(__unchecked: (), rawValue: "FitR")
    public static let fitB = Self(__unchecked: (), rawValue: "FitB")
    public static let fitBH = Self(__unchecked: (), rawValue: "FitBH")
    public static let fitBV = Self(__unchecked: (), rawValue: "FitBV")

    public static let parent = Self(__unchecked: (), rawValue: "Parent")
    public static let kids = Self(__unchecked: (), rawValue: "Kids")
    public static let count = Self(__unchecked: (), rawValue: "Count")
    public static let mediaBox = Self(__unchecked: (), rawValue: "MediaBox")
    public static let cropBox = Self(__unchecked: (), rawValue: "CropBox")
    public static let contents = Self(__unchecked: (), rawValue: "Contents")
    public static let resources = Self(__unchecked: (), rawValue: "Resources")
    public static let rotate = Self(__unchecked: (), rawValue: "Rotate")

    public static let font = Self(__unchecked: (), rawValue: "Font")
    public static let xObject = Self(__unchecked: (), rawValue: "XObject")
    public static let extGState = Self(__unchecked: (), rawValue: "ExtGState")
    public static let procSet = Self(__unchecked: (), rawValue: "ProcSet")

    public static let subtype = Self(__unchecked: (), rawValue: "Subtype")
    public static let type1 = Self(__unchecked: (), rawValue: "Type1")
    public static let trueType = Self(__unchecked: (), rawValue: "TrueType")
    public static let type0 = Self(__unchecked: (), rawValue: "Type0")
    public static let cidFontType2 = Self(__unchecked: (), rawValue: "CIDFontType2")
    public static let identityH = Self(__unchecked: (), rawValue: "Identity-H")
    public static let identity = Self(__unchecked: (), rawValue: "Identity")
    public static let descendantFonts = Self(__unchecked: (), rawValue: "DescendantFonts")
    public static let cidSystemInfo = Self(__unchecked: (), rawValue: "CIDSystemInfo")
    public static let cidToGIDMap = Self(__unchecked: (), rawValue: "CIDToGIDMap")
    public static let registry = Self(__unchecked: (), rawValue: "Registry")
    public static let ordering = Self(__unchecked: (), rawValue: "Ordering")
    public static let supplement = Self(__unchecked: (), rawValue: "Supplement")
    public static let defaultWidth = Self(__unchecked: (), rawValue: "DW")
    public static let cidWidths = Self(__unchecked: (), rawValue: "W")
    public static let baseFont = Self(__unchecked: (), rawValue: "BaseFont")
    public static let encoding = Self(__unchecked: (), rawValue: "Encoding")
    public static let winAnsiEncoding = Self(__unchecked: (), rawValue: "WinAnsiEncoding")

    public static let length = Self(__unchecked: (), rawValue: "Length")
    public static let filter = Self(__unchecked: (), rawValue: "Filter")
    public static let flateDecode = Self(__unchecked: (), rawValue: "FlateDecode")
    public static let decodeParms = Self(__unchecked: (), rawValue: "DecodeParms")

    public static let image = Self(__unchecked: (), rawValue: "Image")
    public static let width = Self(__unchecked: (), rawValue: "Width")
    public static let height = Self(__unchecked: (), rawValue: "Height")
    public static let colorSpace = Self(__unchecked: (), rawValue: "ColorSpace")
    public static let bitsPerComponent = Self(__unchecked: (), rawValue: "BitsPerComponent")
    public static let dctDecode = Self(__unchecked: (), rawValue: "DCTDecode")

    public static let deviceRGB = Self(__unchecked: (), rawValue: "DeviceRGB")
    public static let deviceGray = Self(__unchecked: (), rawValue: "DeviceGray")
    public static let deviceCMYK = Self(__unchecked: (), rawValue: "DeviceCMYK")

    public static let helvetica = Self(__unchecked: (), rawValue: "Helvetica")
    public static let helveticaBold = Self(__unchecked: (), rawValue: "Helvetica-Bold")
    public static let helveticaOblique = Self(__unchecked: (), rawValue: "Helvetica-Oblique")
    public static let helveticaBoldOblique = Self(
        __unchecked: (),
        rawValue: "Helvetica-BoldOblique"
    )
    public static let timesRoman = Self(__unchecked: (), rawValue: "Times-Roman")
    public static let timesBold = Self(__unchecked: (), rawValue: "Times-Bold")
    public static let timesItalic = Self(__unchecked: (), rawValue: "Times-Italic")
    public static let timesBoldItalic = Self(__unchecked: (), rawValue: "Times-BoldItalic")
    public static let courier = Self(__unchecked: (), rawValue: "Courier")
    public static let courierBold = Self(__unchecked: (), rawValue: "Courier-Bold")
    public static let courierOblique = Self(__unchecked: (), rawValue: "Courier-Oblique")
    public static let courierBoldOblique = Self(__unchecked: (), rawValue: "Courier-BoldOblique")
    public static let symbol = Self(__unchecked: (), rawValue: "Symbol")
    public static let zapfDingbats = Self(__unchecked: (), rawValue: "ZapfDingbats")

    public static let fontDescriptor = Self(__unchecked: (), rawValue: "FontDescriptor")

    // swift-format-ignore: DontRepeatTypeInStaticProperties
    public static let fontName = Self(__unchecked: (), rawValue: "FontName")
    public static let fontFlags = Self(__unchecked: (), rawValue: "Flags")
    public static let fontBBox = Self(__unchecked: (), rawValue: "FontBBox")
    public static let italicAngle = Self(__unchecked: (), rawValue: "ItalicAngle")
    public static let ascent = Self(__unchecked: (), rawValue: "Ascent")
    public static let descent = Self(__unchecked: (), rawValue: "Descent")
    public static let leading = Self(__unchecked: (), rawValue: "Leading")
    public static let capHeight = Self(__unchecked: (), rawValue: "CapHeight")
    public static let xHeight = Self(__unchecked: (), rawValue: "XHeight")
    public static let stemV = Self(__unchecked: (), rawValue: "StemV")
    public static let stemH = Self(__unchecked: (), rawValue: "StemH")
    public static let missingWidth = Self(__unchecked: (), rawValue: "MissingWidth")
    public static let fontFile2 = Self(__unchecked: (), rawValue: "FontFile2")
    public static let firstChar = Self(__unchecked: (), rawValue: "FirstChar")
    public static let lastChar = Self(__unchecked: (), rawValue: "LastChar")
    public static let widths = Self(__unchecked: (), rawValue: "Widths")
    public static let length1 = Self(__unchecked: (), rawValue: "Length1")
    public static let toUnicode = Self(__unchecked: (), rawValue: "ToUnicode")

    public static let pdf = Self(__unchecked: (), rawValue: "PDF")
    public static let text = Self(__unchecked: (), rawValue: "Text")
    public static let imageb = Self(__unchecked: (), rawValue: "ImageB")
    public static let imagec = Self(__unchecked: (), rawValue: "ImageC")
    public static let imagei = Self(__unchecked: (), rawValue: "ImageI")

    public static let title = Self(__unchecked: (), rawValue: "Title")
    public static let author = Self(__unchecked: (), rawValue: "Author")
    public static let subject = Self(__unchecked: (), rawValue: "Subject")
    public static let keywords = Self(__unchecked: (), rawValue: "Keywords")
    public static let creator = Self(__unchecked: (), rawValue: "Creator")
    public static let producer = Self(__unchecked: (), rawValue: "Producer")
    public static let creationDate = Self(__unchecked: (), rawValue: "CreationDate")
    public static let modDate = Self(__unchecked: (), rawValue: "ModDate")

    public static let size = Self(__unchecked: (), rawValue: "Size")
    public static let root = Self(__unchecked: (), rawValue: "Root")
    public static let info = Self(__unchecked: (), rawValue: "Info")

    public static let annots = Self(__unchecked: (), rawValue: "Annots")
    public static let annot = Self(__unchecked: (), rawValue: "Annot")
    public static let link = Self(__unchecked: (), rawValue: "Link")
    public static let rect = Self(__unchecked: (), rawValue: "Rect")
    public static let border = Self(__unchecked: (), rawValue: "Border")
    public static let a = Self(__unchecked: (), rawValue: "A")
    public static let s = Self(__unchecked: (), rawValue: "S")
    public static let uri = Self(__unchecked: (), rawValue: "URI")

    public static let table = Self(__unchecked: (), rawValue: "Table")
    public static let tr = Self(__unchecked: (), rawValue: "TR")
    public static let th = Self(__unchecked: (), rawValue: "TH")
    public static let td = Self(__unchecked: (), rawValue: "TD")
    public static let thead = Self(__unchecked: (), rawValue: "THead")
    public static let tbody = Self(__unchecked: (), rawValue: "TBody")
    public static let tfoot = Self(__unchecked: (), rawValue: "TFoot")

    public static let caption = Self(__unchecked: (), rawValue: "Caption")

    public static let rowSpan = Self(__unchecked: (), rawValue: "RowSpan")
    public static let colSpan = Self(__unchecked: (), rawValue: "ColSpan")
    public static let headers = Self(__unchecked: (), rawValue: "Headers")
    public static let scope = Self(__unchecked: (), rawValue: "Scope")
    public static let summary = Self(__unchecked: (), rawValue: "Summary")
    public static let short = Self(__unchecked: (), rawValue: "Short")

    public static let row = Self(__unchecked: (), rawValue: "Row")
    public static let column = Self(__unchecked: (), rawValue: "Column")
    public static let both = Self(__unchecked: (), rawValue: "Both")

    public static let span = Self(__unchecked: (), rawValue: "Span")
    public static let actualText = Self(__unchecked: (), rawValue: "ActualText")

    public static let bleedBox = Self(__unchecked: (), rawValue: "BleedBox")
    public static let trimBox = Self(__unchecked: (), rawValue: "TrimBox")
    public static let artBox = Self(__unchecked: (), rawValue: "ArtBox")
    public static let sMask = Self(__unchecked: (), rawValue: "SMask")
    public static let viewerPreferences = Self(__unchecked: (), rawValue: "ViewerPreferences")
    public static let hideToolbar = Self(__unchecked: (), rawValue: "HideToolbar")
    public static let hideMenubar = Self(__unchecked: (), rawValue: "HideMenubar")
    public static let hideWindowUI = Self(__unchecked: (), rawValue: "HideWindowUI")
    public static let fitWindow = Self(__unchecked: (), rawValue: "FitWindow")
    public static let centerWindow = Self(__unchecked: (), rawValue: "CenterWindow")
    public static let displayDocTitle = Self(__unchecked: (), rawValue: "DisplayDocTitle")
    public static let nonFullScreenPageMode = Self(__unchecked: (), rawValue: "NonFullScreenPageMode")
    public static let direction = Self(__unchecked: (), rawValue: "Direction")
    public static let viewArea = Self(__unchecked: (), rawValue: "ViewArea")
    public static let viewClip = Self(__unchecked: (), rawValue: "ViewClip")
    public static let printArea = Self(__unchecked: (), rawValue: "PrintArea")
    public static let printClip = Self(__unchecked: (), rawValue: "PrintClip")
    public static let printScaling = Self(__unchecked: (), rawValue: "PrintScaling")
    public static let duplex = Self(__unchecked: (), rawValue: "Duplex")
    public static let pickTrayByPDFSize = Self(__unchecked: (), rawValue: "PickTrayByPDFSize")
    public static let printPageRange = Self(__unchecked: (), rawValue: "PrintPageRange")
    public static let numCopies = Self(__unchecked: (), rawValue: "NumCopies")
    public static let enforce = Self(__unchecked: (), rawValue: "Enforce")
    public static let named = Self(__unchecked: (), rawValue: "Named")
    public static let n = Self(__unchecked: (), rawValue: "N")
    public static let javaScript = Self(__unchecked: (), rawValue: "JavaScript")
    public static let js = Self(__unchecked: (), rawValue: "JS")
    public static let isMap = Self(__unchecked: (), rawValue: "IsMap")
    public static let c = Self(__unchecked: (), rawValue: "C")
    public static let f = Self(__unchecked: (), rawValue: "F")
    public static let nm = Self(__unchecked: (), rawValue: "NM")
    public static let m = Self(__unchecked: (), rawValue: "M")
    public static let structParent = Self(__unchecked: (), rawValue: "StructParent")
    public static let strokingAlpha = Self(__unchecked: (), rawValue: "CA")
    public static let nonStrokingAlpha = Self(__unchecked: (), rawValue: "ca")
    public static let bm = Self(__unchecked: (), rawValue: "BM")
    public static let lang = Self(__unchecked: (), rawValue: "Lang")
    public static let ap = Self(__unchecked: (), rawValue: "AP")
    public static let appearanceState = Self(__unchecked: (), rawValue: "AS")
    public static let r = Self(__unchecked: (), rawValue: "R")
    public static let d = Self(__unchecked: (), rawValue: "D")
    public static let h = Self(__unchecked: (), rawValue: "H")
    public static let quadPoints = Self(__unchecked: (), rawValue: "QuadPoints")
    public static let bBox = Self(__unchecked: (), rawValue: "BBox")
    public static let form = Self(__unchecked: (), rawValue: "Form")
}

extension ISO.`32000`.COS.Name: Binary.Serializable {

    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ name: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(.ascii.solidus)

        // swift-linter:disable:next chained rawvalue access
        // REASON: A name serializes byte by byte from its spelling (ISO 32000 7.3.5); the receiver is the name being serialized, of this type.
        for byte in name.rawValue.utf8.lazy.map(Byte.init(bitPattern:)) {
            let raw = byte.underlying
            if shouldEscapeNameByte(raw) {
                buffer.append(.ascii.numberSign)
                buffer.append(hexChar(raw >> 4).byte)
                buffer.append(hexChar(raw & 0x0F).byte)
            } else {
                buffer.append(byte)
            }
        }
    }

    private static func shouldEscapeNameByte(_ byte: UInt8) -> Bool {
        if !ASCII.Classification.isVisible(byte) { return true }
        if byte == .ascii.numberSign { return true }
        if byte == .ascii.leftParenthesis || byte == .ascii.rightParenthesis { return true }
        if byte == .ascii.lessThanSign || byte == .ascii.greaterThanSign { return true }
        if byte == .ascii.leftBracket || byte == .ascii.rightBracket { return true }
        if byte == .ascii.leftBrace || byte == .ascii.rightBrace { return true }
        if byte == .ascii.solidus { return true }
        if byte == .ascii.percentSign { return true }
        return false
    }

    private static func hexChar(_ nibble: UInt8) -> ASCII.Code {
        ASCII.Hexadecimal.code(nibble, case: .upper) ?? 0x30
    }
}
