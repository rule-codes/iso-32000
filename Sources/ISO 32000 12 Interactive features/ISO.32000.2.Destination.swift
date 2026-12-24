public import Geometry
import IEC
import IEC_61966
import IEC_61966_2_1
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_8_Graphics

extension ISO.`32000`.`2` {

    public enum Destination: Sendable, Equatable, Hashable {

        case xyz(
            page: Int,
            left: ISO.`32000`.`2`.UserSpace.X?,
            top: ISO.`32000`.`2`.UserSpace.Y?,
            zoom: Double?
        )

        case fit(page: Int)

        case fitH(page: Int, top: ISO.`32000`.`2`.UserSpace.Y?)

        case fitV(page: Int, left: ISO.`32000`.`2`.UserSpace.X?)

        case fitR(
            page: Int,
            left: ISO.`32000`.`2`.UserSpace.X,
            bottom: ISO.`32000`.`2`.UserSpace.Y,
            right: ISO.`32000`.`2`.UserSpace.X,
            top: ISO.`32000`.`2`.UserSpace.Y
        )

        case fitB(page: Int)

        case fitBH(page: Int, top: ISO.`32000`.`2`.UserSpace.Y?)

        case fitBV(page: Int, left: ISO.`32000`.`2`.UserSpace.X?)

        case named(String)
    }
}

extension ISO.`32000`.`2`.Destination {

    public var pageIndex: Int? {
        switch self {
        case .xyz(let page, _, _, _): return page
        case .fit(let page): return page
        case .fitH(let page, _): return page
        case .fitV(let page, _): return page
        case .fitR(let page, _, _, _, _): return page
        case .fitB(let page): return page
        case .fitBH(let page, _): return page
        case .fitBV(let page, _): return page
        case .named: return nil
        }
    }
}
