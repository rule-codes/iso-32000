import Binary
import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Standard_Library_Extensions

extension ISO.`32000` {
    public typealias Table = ISO.`32000`.`14`.`8`.`4`.`8`.`3`.Table
    public typealias TR = ISO.`32000`.`14`.`8`.`4`.`8`.`3`.TR
    public typealias TH = ISO.`32000`.`14`.`8`.`4`.`8`.`3`.TH
    public typealias TD = ISO.`32000`.`14`.`8`.`4`.`8`.`3`.TD
    public typealias THead = ISO.`32000`.`14`.`8`.`4`.`8`.`3`.THead
    public typealias TBody = ISO.`32000`.`14`.`8`.`4`.`8`.`3`.TBody
    public typealias TFoot = ISO.`32000`.`14`.`8`.`4`.`8`.`3`.TFoot
}

extension ISO.`32000`.Table {
    @available(*, deprecated, message: "use ISO.`32000`.TR")
    public typealias Row = ISO.`32000`.TR
    @available(*, deprecated, message: "use ISO.`32000`.THead")
    public typealias Header = ISO.`32000`.THead
    @available(*, deprecated, message: "use ISO.`32000`.TBody")
    public typealias Body = ISO.`32000`.TBody
    @available(*, deprecated, message: "use ISO.`32000`.TFoot")
    public typealias Footer = ISO.`32000`.TFoot
}

extension ISO.`32000`.TR {
    @available(*, deprecated, message: "use ISO.`32000`.TD")
    public typealias Cell = ISO.`32000`.TD
}

extension ISO.`32000`.THead {
    @available(*, deprecated, message: "use ISO.`32000`.TH")
    public typealias Cell = ISO.`32000`.TH
}
