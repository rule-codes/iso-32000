public import Finite
public import Geometry
public import ISO_32000_3_Terms_and_definitions
import Interval
public import Numeric
import Quantizer

extension ISO.`32000`.`8`.`4`.Graphics.State {

    public struct Stack<State: Sendable>: Sendable {
        private var states: [State]

        public init(initial: State) {
            self.states = [initial]
        }
    }
}

extension ISO.`32000`.`8`.`4`.Graphics.State.Stack {
    public var current: State {
        get { states[states.index(before: states.endIndex)] }
        set { states[states.index(before: states.endIndex)] = newValue }
    }

    public var depth: Int {
        states.count
    }

    public mutating func save() {
        states.append(current)
    }

    @discardableResult
    public mutating func restore() -> Bool {
        guard states.count > 1 else { return false }
        states.removeLast()
        return true
    }

    public mutating func withSavedState<T, E: Swift::Error>(
        _ body: (inout Self) throws(E) -> T
    ) throws(E) -> T {
        save()
        defer { restore() }
        return try body(&self)
    }
}

extension ISO.`32000`.`8`.`4`.Graphics.State.Stack: Equatable
where State: Equatable {}

extension ISO.`32000`.`8`.`4`.Graphics.State.Stack: Hashable
where State: Hashable {}

extension ISO.`32000`.`8`.`4`.Graphics.State.Stack {
    @inlinable
    public mutating func concatenate<TextState>(
        _ transform: ISO.`32000`.Transform<ISO_32000_3_Terms_and_definitions::UserSpace>
    ) where State == ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent<TextState> {
        precondition(
            transform[2, 0] == 0 && transform[2, 1] == 0 && transform[2, 2] == 1,
            "PDF requires an affine homogeneous matrix"
        )
        current.ctm *= transform
    }

    @inlinable
    public mutating func translate<TextState>(
        dx: ISO.`32000`.UserSpace.Dx,
        dy: ISO.`32000`.UserSpace.Dy
    ) where State == ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent<TextState> {
        concatenate(.init(rows: [[1, 0, dx.underlying], [0, 1, dy.underlying], [0, 0, 1]]))
    }

    @inlinable
    public mutating func scale<TextState>(
        x: ISO.`32000`.UserSpace.X,
        y: ISO.`32000`.UserSpace.Y
    ) where State == ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent<TextState> {
        concatenate(.init(rows: [[x.underlying, 0, 0], [0, y.underlying, 0], [0, 0, 1]]))
    }

    @inlinable
    public mutating func rotate<TextState>(
        _ angle: Angle.Radian.Value<Double>
    ) where State == ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent<TextState> {
        let c = angle.cos.value
        let s = angle.sin.value
        concatenate(.init(rows: [[c, -s, 0], [s, c, 0], [0, 0, 1]]))
    }

    @inlinable
    public mutating func setFillColor<TextState>(
        _ color: ISO.`32000`.`8`.`4`.Graphics.State.Color
    ) where State == ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent<TextState> {
        current.nonstrokingColor = color
    }

    @inlinable
    public mutating func setStrokeColor<TextState>(
        _ color: ISO.`32000`.`8`.`4`.Graphics.State.Color
    ) where State == ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent<TextState> {
        current.strokingColor = color
    }

    @inlinable
    public mutating func setLineWidth<TextState>(
        _ width: ISO.`32000`.UserSpace.Width
    ) where State == ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent<TextState> {
        current.lineWidth = width
    }

    @inlinable
    public mutating func setLineCap<TextState>(
        _ cap: ISO.`32000`.`8`.`4`.Graphics.State.Line.Cap
    ) where State == ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent<TextState> {
        current.lineCap = cap
    }

    @inlinable
    public mutating func setLineJoin<TextState>(
        _ join: ISO.`32000`.`8`.`4`.Graphics.State.Line.Join
    ) where State == ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent<TextState> {
        current.lineJoin = join
    }

    @inlinable
    public mutating func setDashPattern<TextState>(
        _ pattern: ISO.`32000`.`8`.`4`.Graphics.State.Line.Dash.Pattern
    ) where State == ISO.`32000`.`8`.`4`.Graphics.State.Device.Independent<TextState> {
        current.dashPattern = pattern
    }

    @inlinable
    public func extract() -> State {
        current
    }

    @inlinable
    public mutating func duplicate() {
        save()
    }

    @inlinable
    public func extend<T>(_ f: (Self) -> T) -> T {
        f(self)
    }
}
