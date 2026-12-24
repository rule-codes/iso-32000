import Binary
import Byte
public import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import Standard_Library_Extensions

extension ISO.`32000`.`2`.Table {
    @available(*, deprecated, message: "use ISO.`32000`.`2`.TR")
    public typealias Row = ISO.`32000`.`2`.TR
    @available(*, deprecated, message: "use ISO.`32000`.`2`.THead")
    public typealias Header = ISO.`32000`.`2`.THead
    @available(*, deprecated, message: "use ISO.`32000`.`2`.TBody")
    public typealias Body = ISO.`32000`.`2`.TBody
    @available(*, deprecated, message: "use ISO.`32000`.`2`.TFoot")
    public typealias Footer = ISO.`32000`.`2`.TFoot
}

extension ISO.`32000`.`2`.TR {
    @available(*, deprecated, message: "use ISO.`32000`.`2`.TD")
    public typealias Cell = ISO.`32000`.`2`.TD
}

extension ISO.`32000`.`2`.THead {
    @available(*, deprecated, message: "use ISO.`32000`.`2`.TH")
    public typealias Cell = ISO.`32000`.`2`.TH
}
