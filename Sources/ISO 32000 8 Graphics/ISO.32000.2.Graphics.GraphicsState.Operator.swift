import Geometry
public import ISO_32000_3_Terms_and_definitions
import Interval
import Numeric
import Quantizer

extension ISO.`32000`.`2`.Graphics.GraphicsState {

    public enum Operator: Sendable, Hashable {
        case q

        case Q

        case cm(a: Double, b: Double, c: Double, d: Double, e: Double, f: Double)

        case w(lineWidth: Double)

        case J(lineCap: ISO.`32000`.`2`.Graphics.State.Line.Cap)

        case j(lineJoin: ISO.`32000`.`2`.Graphics.State.Line.Join)

        case M(miterLimit: Double)

        case d(dashArray: [Double], dashPhase: Double)

        case ri(intent: ISO.`32000`.`2`.Graphics.State.Rendering.Intent)

        case i(flatness: Double)

        case gs(dictName: String)
    }
}
