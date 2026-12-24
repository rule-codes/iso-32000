public import IEC
public import IEC_61966
public import IEC_61966_2_1
public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2`.Color {

    public init(_ srgb: IEC.`61966`.`2`.`1`.SRGB) {
        self = .rgb(r: srgb.r, g: srgb.g, b: srgb.b)
    }
}

extension IEC.`61966`.`2`.`1`.SRGB {

    public init(_ color: ISO.`32000`.`2`.Color) {
        switch color {
        case .gray(let g):
            self.init(gray: g)

        case .rgb(let r, let g, let b):
            self.init(r: r, g: g, b: b)

        case .cmyk(let c, let m, let y, let k):

            let r = (1 - c) * (1 - k)
            let g = (1 - m) * (1 - k)
            let b = (1 - y) * (1 - k)
            self.init(r: r, g: g, b: b)
        }
    }
}

extension ISO.`32000`.`2`.Color {

    public typealias sRGB = IEC.`61966`.`2`.`1`.SRGB

}
