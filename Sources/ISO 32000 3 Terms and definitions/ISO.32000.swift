public import Geometry
public import ISO
public import ISO_32000
import Quantizer
internal import Space

extension ISO.`32000`.`2` {

    public typealias UserSpace = Geometry<Double, ISO.`32000`.`2`.Space>
}

extension ISO.`32000`.`2`.UserSpace {

    public typealias Coordinate = ISO.`32000`.`2`.UserSpace.Point<2>
}

extension ISO.`32000`.`2`.UserSpace.Rectangle {

    public var origin: ISO.`32000`.`2`.UserSpace.Coordinate {
        .init(x: llx, y: lly)
    }
}
