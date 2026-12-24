public import ISO
public import Quantizer

extension ISO.`32000`.`2` {

    public enum Space: Quantizable {}
}

extension ISO.`32000`.`2`.Space {
    public typealias Scalar = Double
    public static var quantum: Double { 0.01 }
}
