public import Byte
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2` {

    public protocol Encoding: Sendable {

        static var name: String { get }

        static func encode(_ scalar: Unicode.Scalar) -> Byte?

        static func decode(_ byte: Byte) -> Unicode.Scalar?

        static func canEncode(_ scalar: Unicode.Scalar) -> Bool

        static var decodeTable: [Unicode.Scalar?] { get }
    }
}

extension ISO.`32000`.`2`.Encoding {

    @inlinable
    public static func canEncode(_ scalar: Unicode.Scalar) -> Bool {
        encode(scalar) != nil
    }
}

extension ISO.`32000`.`2`.Encoding {

    @inlinable
    public static func encode<Scalars: Swift.Sequence>(
        _ scalars: Scalars
    ) -> [Byte]? where Scalars.Element == Unicode.Scalar {
        var result: [Byte] = []
        result.reserveCapacity(scalars.underestimatedCount)
        for scalar in scalars {
            guard let byte = encode(scalar) else { return nil }
            result.append(byte)
        }
        return result
    }

}

extension Array where Element == Byte {

    @inlinable
    public init?<E: ISO.`32000`.`2`.Encoding>(
        _ string: some StringProtocol,
        encoding: E.Type
    ) {
        let encoded = Self.encoded(
            string,
            encoding: encoding,
            preservingControlChars: false
        )
        guard encoded.unencodable.isEmpty else { return nil }
        self = encoded.bytes
    }

    @inlinable
    public init<E: ISO.`32000`.`2`.Encoding>(
        _ string: some StringProtocol,
        encoding: E.Type,
        controls: ISO.`32000`.`2`.Controls
    ) throws(ISO.`32000`.`2`.Unencodable) {
        let encoded = Self.encoded(
            string,
            encoding: encoding,
            preservingControlChars: controls == .preserved
        )
        guard encoded.unencodable.isEmpty else { throw ISO.`32000`.`2`.Unencodable(encoded.unencodable) }
        self = encoded.bytes
    }

    @inlinable
    package static func encoded<E: ISO.`32000`.`2`.Encoding>(
        _ string: some StringProtocol,
        encoding: E.Type,
        preservingControlChars: Bool
    ) -> (bytes: [Byte], unencodable: [Unicode.Scalar]) {
        encoded(
            string.unicodeScalars,
            encoding: encoding,
            preservingControlChars: preservingControlChars
        )
    }

    @inlinable
    package static func encoded<E: ISO.`32000`.`2`.Encoding, Scalars: Swift.Sequence>(
        _ scalars: Scalars,
        encoding: E.Type,
        preservingControlChars: Bool
    ) -> (bytes: [Byte], unencodable: [Unicode.Scalar]) where Scalars.Element == Unicode.Scalar {
        var result: [Byte] = []
        result.reserveCapacity(scalars.underestimatedCount)
        let unencodable = encodeEach(
            scalars,
            encoding: encoding,
            preservingControlChars: preservingControlChars
        ) { result.append($0) }
        return (result, unencodable)
    }

    @inlinable
    package static func encodeEach<E: ISO.`32000`.`2`.Encoding>(
        _ string: some StringProtocol,
        encoding: E.Type,
        into emit: (Byte) -> Void
    ) -> [Unicode.Scalar] {
        encodeEach(
            string.unicodeScalars,
            encoding: encoding,
            preservingControlChars: false,
            into: emit
        )
    }

    @inlinable
    package static func encodeEach<E: ISO.`32000`.`2`.Encoding, Scalars: Swift.Sequence>(
        _ scalars: Scalars,
        encoding: E.Type,
        preservingControlChars: Bool,
        into emit: (Byte) -> Void
    ) -> [Unicode.Scalar] where Scalars.Element == Unicode.Scalar {
        var unencodable: [Unicode.Scalar] = []
        for scalar in scalars {
            let value = scalar.value

            if preservingControlChars && value < 0x20 {
                emit(Byte(UInt8(value)))
            } else if let byte = E.encode(scalar) {
                emit(byte)
            } else if !unencodable.contains(scalar) {
                if unencodable.isEmpty { unencodable.reserveCapacity(scalars.underestimatedCount) }
                unencodable.append(scalar)
            }
        }
        return unencodable
    }
}

extension String {

    @inlinable
    public init?<E: ISO.`32000`.`2`.Encoding, Bytes: Swift::Collection>(
        _ bytes: Bytes,
        encoding: E.Type
    ) where Bytes.Element == Byte {
        var scalars = String.UnicodeScalarView()
        scalars.reserveCapacity(bytes.count)
        for byte in bytes {
            guard let scalar = E.decode(byte) else { return nil }
            scalars.append(scalar)
        }
        self.init(scalars)
    }

    @inlinable
    public init<E: ISO.`32000`.`2`.Encoding, Bytes: Swift::Collection>(
        _ bytes: Bytes,
        encoding: E.Type,
        replacement: ISO.`32000`.`2`.Replacement
    ) where Bytes.Element == Byte {
        var scalars = String.UnicodeScalarView()
        scalars.reserveCapacity(bytes.count)
        for byte in bytes {
            if let scalar = E.decode(byte) {
                scalars.append(scalar)
            } else if replacement == .enabled {
                scalars.append("\u{FFFD}")
            }
        }
        self.init(scalars)
    }

}

extension String {

    @inlinable
    public init(_ glyphName: ISO.`32000`.`2`.GlyphName) {
        self.init(decoding: glyphName.bytes, as: UTF8.self)
    }
}

extension ISO.`32000`.`2`.GlyphName: CustomStringConvertible {
    @inlinable
    public var description: String {
        String(self)
    }
}

extension ISO.`32000`.`2`.GlyphName {

    public static let A = ISO.`32000`.`2`.GlyphName("A")
    public static let B = ISO.`32000`.`2`.GlyphName("B")
    public static let C = ISO.`32000`.`2`.GlyphName("C")
    public static let D = ISO.`32000`.`2`.GlyphName("D")
    public static let E = ISO.`32000`.`2`.GlyphName("E")
    public static let F = ISO.`32000`.`2`.GlyphName("F")
    public static let G = ISO.`32000`.`2`.GlyphName("G")
    public static let H = ISO.`32000`.`2`.GlyphName("H")
    public static let I = ISO.`32000`.`2`.GlyphName("I")
    public static let J = ISO.`32000`.`2`.GlyphName("J")
    public static let K = ISO.`32000`.`2`.GlyphName("K")
    public static let L = ISO.`32000`.`2`.GlyphName("L")
    public static let M = ISO.`32000`.`2`.GlyphName("M")
    public static let N = ISO.`32000`.`2`.GlyphName("N")
    public static let O = ISO.`32000`.`2`.GlyphName("O")
    public static let P = ISO.`32000`.`2`.GlyphName("P")
    public static let Q = ISO.`32000`.`2`.GlyphName("Q")
    public static let R = ISO.`32000`.`2`.GlyphName("R")
    public static let S = ISO.`32000`.`2`.GlyphName("S")
    public static let T = ISO.`32000`.`2`.GlyphName("T")
    public static let U = ISO.`32000`.`2`.GlyphName("U")
    public static let V = ISO.`32000`.`2`.GlyphName("V")
    public static let W = ISO.`32000`.`2`.GlyphName("W")
    public static let X = ISO.`32000`.`2`.GlyphName("X")
    public static let Y = ISO.`32000`.`2`.GlyphName("Y")
    public static let Z = ISO.`32000`.`2`.GlyphName("Z")

    public static let a = ISO.`32000`.`2`.GlyphName("a")
    public static let b = ISO.`32000`.`2`.GlyphName("b")
    public static let c = ISO.`32000`.`2`.GlyphName("c")
    public static let d = ISO.`32000`.`2`.GlyphName("d")
    public static let e = ISO.`32000`.`2`.GlyphName("e")
    public static let f = ISO.`32000`.`2`.GlyphName("f")
    public static let g = ISO.`32000`.`2`.GlyphName("g")
    public static let h = ISO.`32000`.`2`.GlyphName("h")
    public static let i = ISO.`32000`.`2`.GlyphName("i")
    public static let j = ISO.`32000`.`2`.GlyphName("j")
    public static let k = ISO.`32000`.`2`.GlyphName("k")
    public static let l = ISO.`32000`.`2`.GlyphName("l")
    public static let m = ISO.`32000`.`2`.GlyphName("m")
    public static let n = ISO.`32000`.`2`.GlyphName("n")
    public static let o = ISO.`32000`.`2`.GlyphName("o")
    public static let p = ISO.`32000`.`2`.GlyphName("p")
    public static let q = ISO.`32000`.`2`.GlyphName("q")
    public static let r = ISO.`32000`.`2`.GlyphName("r")
    public static let s = ISO.`32000`.`2`.GlyphName("s")
    public static let t = ISO.`32000`.`2`.GlyphName("t")
    public static let u = ISO.`32000`.`2`.GlyphName("u")
    public static let v = ISO.`32000`.`2`.GlyphName("v")
    public static let w = ISO.`32000`.`2`.GlyphName("w")
    public static let x = ISO.`32000`.`2`.GlyphName("x")
    public static let y = ISO.`32000`.`2`.GlyphName("y")
    public static let z = ISO.`32000`.`2`.GlyphName("z")

    public static let zero = ISO.`32000`.`2`.GlyphName("zero")
    public static let one = ISO.`32000`.`2`.GlyphName("one")
    public static let two = ISO.`32000`.`2`.GlyphName("two")
    public static let three = ISO.`32000`.`2`.GlyphName("three")
    public static let four = ISO.`32000`.`2`.GlyphName("four")
    public static let five = ISO.`32000`.`2`.GlyphName("five")
    public static let six = ISO.`32000`.`2`.GlyphName("six")
    public static let seven = ISO.`32000`.`2`.GlyphName("seven")
    public static let eight = ISO.`32000`.`2`.GlyphName("eight")
    public static let nine = ISO.`32000`.`2`.GlyphName("nine")

    public static let space = ISO.`32000`.`2`.GlyphName("space")
    public static let exclam = ISO.`32000`.`2`.GlyphName("exclam")
    public static let quotedbl = ISO.`32000`.`2`.GlyphName("quotedbl")
    public static let numbersign = ISO.`32000`.`2`.GlyphName("numbersign")
    public static let dollar = ISO.`32000`.`2`.GlyphName("dollar")
    public static let percent = ISO.`32000`.`2`.GlyphName("percent")
    public static let ampersand = ISO.`32000`.`2`.GlyphName("ampersand")
    public static let quotesingle = ISO.`32000`.`2`.GlyphName("quotesingle")
    public static let parenleft = ISO.`32000`.`2`.GlyphName("parenleft")
    public static let parenright = ISO.`32000`.`2`.GlyphName("parenright")
    public static let asterisk = ISO.`32000`.`2`.GlyphName("asterisk")
    public static let plus = ISO.`32000`.`2`.GlyphName("plus")
    public static let comma = ISO.`32000`.`2`.GlyphName("comma")
    public static let hyphen = ISO.`32000`.`2`.GlyphName("hyphen")
    public static let period = ISO.`32000`.`2`.GlyphName("period")
    public static let slash = ISO.`32000`.`2`.GlyphName("slash")
    public static let colon = ISO.`32000`.`2`.GlyphName("colon")
    public static let semicolon = ISO.`32000`.`2`.GlyphName("semicolon")
    public static let less = ISO.`32000`.`2`.GlyphName("less")
    public static let equal = ISO.`32000`.`2`.GlyphName("equal")
    public static let greater = ISO.`32000`.`2`.GlyphName("greater")
    public static let question = ISO.`32000`.`2`.GlyphName("question")
    public static let at = ISO.`32000`.`2`.GlyphName("at")
    public static let bracketleft = ISO.`32000`.`2`.GlyphName("bracketleft")
    public static let backslash = ISO.`32000`.`2`.GlyphName("backslash")
    public static let bracketright = ISO.`32000`.`2`.GlyphName("bracketright")
    public static let asciicircum = ISO.`32000`.`2`.GlyphName("asciicircum")
    public static let underscore = ISO.`32000`.`2`.GlyphName("underscore")
    public static let grave = ISO.`32000`.`2`.GlyphName("grave")
    public static let braceleft = ISO.`32000`.`2`.GlyphName("braceleft")
    public static let bar = ISO.`32000`.`2`.GlyphName("bar")
    public static let braceright = ISO.`32000`.`2`.GlyphName("braceright")
    public static let asciitilde = ISO.`32000`.`2`.GlyphName("asciitilde")

    public static let Euro = ISO.`32000`.`2`.GlyphName("Euro")
    public static let cent = ISO.`32000`.`2`.GlyphName("cent")
    public static let sterling = ISO.`32000`.`2`.GlyphName("sterling")
    public static let currency = ISO.`32000`.`2`.GlyphName("currency")
    public static let yen = ISO.`32000`.`2`.GlyphName("yen")
    public static let florin = ISO.`32000`.`2`.GlyphName("florin")

    public static let bullet = ISO.`32000`.`2`.GlyphName("bullet")
    public static let ellipsis = ISO.`32000`.`2`.GlyphName("ellipsis")
    public static let emdash = ISO.`32000`.`2`.GlyphName("emdash")
    public static let endash = ISO.`32000`.`2`.GlyphName("endash")
    public static let quoteleft = ISO.`32000`.`2`.GlyphName("quoteleft")
    public static let quoteright = ISO.`32000`.`2`.GlyphName("quoteright")
    public static let quotedblleft = ISO.`32000`.`2`.GlyphName("quotedblleft")
    public static let quotedblright = ISO.`32000`.`2`.GlyphName("quotedblright")
    public static let quotesinglbase = ISO.`32000`.`2`.GlyphName("quotesinglbase")
    public static let quotedblbase = ISO.`32000`.`2`.GlyphName("quotedblbase")
    public static let dagger = ISO.`32000`.`2`.GlyphName("dagger")
    public static let daggerdbl = ISO.`32000`.`2`.GlyphName("daggerdbl")
    public static let perthousand = ISO.`32000`.`2`.GlyphName("perthousand")
    public static let guilsinglleft = ISO.`32000`.`2`.GlyphName("guilsinglleft")
    public static let guilsinglright = ISO.`32000`.`2`.GlyphName("guilsinglright")
    public static let guillemotleft = ISO.`32000`.`2`.GlyphName("guillemotleft")
    public static let guillemotright = ISO.`32000`.`2`.GlyphName("guillemotright")

    public static let fi = ISO.`32000`.`2`.GlyphName("fi")
    public static let fl = ISO.`32000`.`2`.GlyphName("fl")
    public static let ff = ISO.`32000`.`2`.GlyphName("ff")
    public static let ffi = ISO.`32000`.`2`.GlyphName("ffi")
    public static let ffl = ISO.`32000`.`2`.GlyphName("ffl")

    public static let Aacute = ISO.`32000`.`2`.GlyphName("Aacute")
    public static let Acircumflex = ISO.`32000`.`2`.GlyphName("Acircumflex")
    public static let Adieresis = ISO.`32000`.`2`.GlyphName("Adieresis")
    public static let Agrave = ISO.`32000`.`2`.GlyphName("Agrave")
    public static let Aring = ISO.`32000`.`2`.GlyphName("Aring")
    public static let Atilde = ISO.`32000`.`2`.GlyphName("Atilde")
    public static let AE = ISO.`32000`.`2`.GlyphName("AE")
    public static let Ccedilla = ISO.`32000`.`2`.GlyphName("Ccedilla")
    public static let Eacute = ISO.`32000`.`2`.GlyphName("Eacute")
    public static let Ecircumflex = ISO.`32000`.`2`.GlyphName("Ecircumflex")
    public static let Edieresis = ISO.`32000`.`2`.GlyphName("Edieresis")
    public static let Egrave = ISO.`32000`.`2`.GlyphName("Egrave")
    public static let Eth = ISO.`32000`.`2`.GlyphName("Eth")
    public static let Iacute = ISO.`32000`.`2`.GlyphName("Iacute")
    public static let Icircumflex = ISO.`32000`.`2`.GlyphName("Icircumflex")
    public static let Idieresis = ISO.`32000`.`2`.GlyphName("Idieresis")
    public static let Igrave = ISO.`32000`.`2`.GlyphName("Igrave")
    public static let Ntilde = ISO.`32000`.`2`.GlyphName("Ntilde")
    public static let Oacute = ISO.`32000`.`2`.GlyphName("Oacute")
    public static let Ocircumflex = ISO.`32000`.`2`.GlyphName("Ocircumflex")
    public static let Odieresis = ISO.`32000`.`2`.GlyphName("Odieresis")
    public static let Ograve = ISO.`32000`.`2`.GlyphName("Ograve")
    public static let Oslash = ISO.`32000`.`2`.GlyphName("Oslash")
    public static let Otilde = ISO.`32000`.`2`.GlyphName("Otilde")
    public static let OE = ISO.`32000`.`2`.GlyphName("OE")
    public static let Scaron = ISO.`32000`.`2`.GlyphName("Scaron")
    public static let Thorn = ISO.`32000`.`2`.GlyphName("Thorn")
    public static let Uacute = ISO.`32000`.`2`.GlyphName("Uacute")
    public static let Ucircumflex = ISO.`32000`.`2`.GlyphName("Ucircumflex")
    public static let Udieresis = ISO.`32000`.`2`.GlyphName("Udieresis")
    public static let Ugrave = ISO.`32000`.`2`.GlyphName("Ugrave")
    public static let Yacute = ISO.`32000`.`2`.GlyphName("Yacute")
    public static let Ydieresis = ISO.`32000`.`2`.GlyphName("Ydieresis")
    public static let Zcaron = ISO.`32000`.`2`.GlyphName("Zcaron")
    public static let Lslash = ISO.`32000`.`2`.GlyphName("Lslash")

    public static let aacute = ISO.`32000`.`2`.GlyphName("aacute")
    public static let acircumflex = ISO.`32000`.`2`.GlyphName("acircumflex")
    public static let adieresis = ISO.`32000`.`2`.GlyphName("adieresis")
    public static let agrave = ISO.`32000`.`2`.GlyphName("agrave")
    public static let aring = ISO.`32000`.`2`.GlyphName("aring")
    public static let atilde = ISO.`32000`.`2`.GlyphName("atilde")
    public static let ae = ISO.`32000`.`2`.GlyphName("ae")
    public static let ccedilla = ISO.`32000`.`2`.GlyphName("ccedilla")
    public static let eacute = ISO.`32000`.`2`.GlyphName("eacute")
    public static let ecircumflex = ISO.`32000`.`2`.GlyphName("ecircumflex")
    public static let edieresis = ISO.`32000`.`2`.GlyphName("edieresis")
    public static let egrave = ISO.`32000`.`2`.GlyphName("egrave")
    public static let eth = ISO.`32000`.`2`.GlyphName("eth")
    public static let iacute = ISO.`32000`.`2`.GlyphName("iacute")
    public static let icircumflex = ISO.`32000`.`2`.GlyphName("icircumflex")
    public static let idieresis = ISO.`32000`.`2`.GlyphName("idieresis")
    public static let igrave = ISO.`32000`.`2`.GlyphName("igrave")
    public static let ntilde = ISO.`32000`.`2`.GlyphName("ntilde")
    public static let oacute = ISO.`32000`.`2`.GlyphName("oacute")
    public static let ocircumflex = ISO.`32000`.`2`.GlyphName("ocircumflex")
    public static let odieresis = ISO.`32000`.`2`.GlyphName("odieresis")
    public static let ograve = ISO.`32000`.`2`.GlyphName("ograve")
    public static let oslash = ISO.`32000`.`2`.GlyphName("oslash")
    public static let otilde = ISO.`32000`.`2`.GlyphName("otilde")
    public static let oe = ISO.`32000`.`2`.GlyphName("oe")
    public static let scaron = ISO.`32000`.`2`.GlyphName("scaron")
    public static let thorn = ISO.`32000`.`2`.GlyphName("thorn")
    public static let uacute = ISO.`32000`.`2`.GlyphName("uacute")
    public static let ucircumflex = ISO.`32000`.`2`.GlyphName("ucircumflex")
    public static let udieresis = ISO.`32000`.`2`.GlyphName("udieresis")
    public static let ugrave = ISO.`32000`.`2`.GlyphName("ugrave")
    public static let yacute = ISO.`32000`.`2`.GlyphName("yacute")
    public static let ydieresis = ISO.`32000`.`2`.GlyphName("ydieresis")
    public static let zcaron = ISO.`32000`.`2`.GlyphName("zcaron")
    public static let lslash = ISO.`32000`.`2`.GlyphName("lslash")
    public static let germandbls = ISO.`32000`.`2`.GlyphName("germandbls")
    public static let dotlessi = ISO.`32000`.`2`.GlyphName("dotlessi")

    public static let acute = ISO.`32000`.`2`.GlyphName("acute")
    public static let breve = ISO.`32000`.`2`.GlyphName("breve")
    public static let caron = ISO.`32000`.`2`.GlyphName("caron")
    public static let cedilla = ISO.`32000`.`2`.GlyphName("cedilla")
    public static let circumflex = ISO.`32000`.`2`.GlyphName("circumflex")
    public static let dieresis = ISO.`32000`.`2`.GlyphName("dieresis")
    public static let dotaccent = ISO.`32000`.`2`.GlyphName("dotaccent")
    public static let hungarumlaut = ISO.`32000`.`2`.GlyphName("hungarumlaut")
    public static let macron = ISO.`32000`.`2`.GlyphName("macron")
    public static let ogonek = ISO.`32000`.`2`.GlyphName("ogonek")
    public static let ring = ISO.`32000`.`2`.GlyphName("ring")
    public static let tilde = ISO.`32000`.`2`.GlyphName("tilde")

    public static let onehalf = ISO.`32000`.`2`.GlyphName("onehalf")
    public static let onequarter = ISO.`32000`.`2`.GlyphName("onequarter")
    public static let threequarters = ISO.`32000`.`2`.GlyphName("threequarters")
    public static let onesuperior = ISO.`32000`.`2`.GlyphName("onesuperior")
    public static let twosuperior = ISO.`32000`.`2`.GlyphName("twosuperior")
    public static let threesuperior = ISO.`32000`.`2`.GlyphName("threesuperior")
    public static let fraction = ISO.`32000`.`2`.GlyphName("fraction")
    public static let plusminus = ISO.`32000`.`2`.GlyphName("plusminus")
    public static let multiply = ISO.`32000`.`2`.GlyphName("multiply")
    public static let divide = ISO.`32000`.`2`.GlyphName("divide")
    public static let minus = ISO.`32000`.`2`.GlyphName("minus")
    public static let degree = ISO.`32000`.`2`.GlyphName("degree")
    public static let mu = ISO.`32000`.`2`.GlyphName("mu")
    public static let logicalnot = ISO.`32000`.`2`.GlyphName("logicalnot")

    public static let copyright = ISO.`32000`.`2`.GlyphName("copyright")
    public static let registered = ISO.`32000`.`2`.GlyphName("registered")
    public static let trademark = ISO.`32000`.`2`.GlyphName("trademark")
    public static let section = ISO.`32000`.`2`.GlyphName("section")
    public static let paragraph = ISO.`32000`.`2`.GlyphName("paragraph")
    public static let brokenbar = ISO.`32000`.`2`.GlyphName("brokenbar")
    public static let ordfeminine = ISO.`32000`.`2`.GlyphName("ordfeminine")
    public static let ordmasculine = ISO.`32000`.`2`.GlyphName("ordmasculine")
    public static let exclamdown = ISO.`32000`.`2`.GlyphName("exclamdown")
    public static let questiondown = ISO.`32000`.`2`.GlyphName("questiondown")
    public static let periodcentered = ISO.`32000`.`2`.GlyphName("periodcentered")
}
