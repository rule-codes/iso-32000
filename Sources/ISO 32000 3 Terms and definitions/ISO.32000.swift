public import Geometry
public import ISO
public import Quantizer
internal import Space

extension ISO {
    public enum `32000` {}
}

extension ISO.`32000` {

    public enum Space: Quantizable {}

    public typealias UserSpace = Geometry<Double, ISO.`32000`.Space>
}

extension ISO.`32000`.Space {
    public typealias Scalar = Double
    public static var quantum: Double { 0.01 }
}

extension ISO.`32000`.UserSpace {

    public typealias Coordinate = ISO.`32000`.UserSpace.Point<2>
}

extension ISO.`32000`.UserSpace.Rectangle {

    public var origin: ISO.`32000`.UserSpace.Coordinate {
        .init(x: llx, y: lly)
    }
}
