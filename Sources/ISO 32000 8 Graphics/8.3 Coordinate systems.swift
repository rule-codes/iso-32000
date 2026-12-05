public import Geometry
public import ISO_32000_3_Terms_and_definitions
import Space
import Tagged

extension ISO.`32000`.`8` {

    public enum `3` {}
}

extension ISO.`32000`.`8`.`3` {
}

extension ISO.`32000`.`8`.`3`.`2` {
}

extension ISO.`32000`.`8`.`3`.`2`.`3` {

    public typealias UserSpace = ISO.`32000`.UserSpace
}

extension ISO.`32000`.UserSpace.Length {

    public static let inch: Self = .quantized(72)

    @inlinable
    public static func inches(_ value: Double) -> Self { Self.quantized(value * 72) }

    @inlinable
    public static func millimeters(_ value: Double) -> Self { Self.quantized(value * 2.83465) }

    @inlinable
    public static func centimeters(_ value: Double) -> Self { Self.quantized(value * 28.3465) }

    @inlinable
    public static func pixels(_ value: Double, dpi: Double = 96) -> Self { Self.quantized(value * 72 / dpi) }

    @inlinable
    public var inches: Self { Self.quantized(underlying / 72) }

    @inlinable
    public var millimeters: Self { Self.quantized(underlying / 2.83465) }

    @inlinable
    public var centimeters: Self { Self.quantized(underlying / 28.3465) }
}

extension ISO.`32000`.UserSpace.Width {

    public static let inch: Self = .quantized(72)

    @inlinable
    public static func inches(_ value: Double) -> Self { Self.quantized(value * 72) }

    @inlinable
    public static func millimeters(_ value: Double) -> Self { Self.quantized(value * 2.83465) }

    @inlinable
    public static func centimeters(_ value: Double) -> Self { Self.quantized(value * 28.3465) }

    @inlinable
    public static func pixels(_ value: Double, dpi: Double = 96) -> Self { Self.quantized(value * 72 / dpi) }
}

extension ISO.`32000`.UserSpace.Height {

    public static let inch: Self = .quantized(72)

    @inlinable
    public static func inches(_ value: Double) -> Self { Self.quantized(value * 72) }

    @inlinable
    public static func millimeters(_ value: Double) -> Self { Self.quantized(value * 2.83465) }

    @inlinable
    public static func centimeters(_ value: Double) -> Self { Self.quantized(value * 28.3465) }

    @inlinable
    public static func pixels(_ value: Double, dpi: Double = 96) -> Self { Self.quantized(value * 72 / dpi) }
}

extension ISO.`32000`.`8`.`3`.`2`.`3`.UserSpace.Rectangle {

    public static let a4 = Self(
        x: .quantized(0),
        y: .quantized(0),
        width: .quantized(595.276),
        height: .quantized(841.890)
    )

    public static let a3 = Self(
        x: .quantized(0),
        y: .quantized(0),
        width: .quantized(841.890),
        height: .quantized(1190.551)
    )

    public static let a5 = Self(
        x: .quantized(0),
        y: .quantized(0),
        width: .quantized(419.528),
        height: .quantized(595.276)
    )

    public static let letter = Self(x: .quantized(0), y: .quantized(0), width: .quantized(612), height: .quantized(792))

    public static let legal = Self(x: .quantized(0), y: .quantized(0), width: .quantized(612), height: .quantized(1008))

    public static let tabloid = Self(
        x: .quantized(0),
        y: .quantized(0),
        width: .quantized(792),
        height: .quantized(1224)
    )
}

extension ISO.`32000`.`8`.`3`.`2`.`3`.UserSpace.Rectangle {

    public var landscape: Self {

        if width >= height { return self }
        var result = self

        result.halfExtents = Geometry.Size(
            width: halfExtents.height.retag(Space::Space.Extent.X<UserSpace>.self),
            height: halfExtents.width.retag(Space::Space.Extent.Y<UserSpace>.self)
        )
        return result
    }

    public var portrait: Self {
        if height >= width { return self }
        var result = self
        result.halfExtents = Geometry.Size(
            width: halfExtents.height.retag(Space::Space.Extent.X<UserSpace>.self),
            height: halfExtents.width.retag(Space::Space.Extent.Y<UserSpace>.self)
        )
        return result
    }
}

extension ISO.`32000`.`8`.`3`.`2`.`3`.UserSpace.Coordinate {

    public static func fromTopLeft(
        x: ISO.`32000`.UserSpace.X,
        topY: ISO.`32000`.UserSpace.Dy,
        pageTop: ISO.`32000`.UserSpace.Y
    ) -> Self {
        Self(x: x, y: pageTop - topY)
    }

    public func topLeftY(
        pageTop: ISO.`32000`.UserSpace.Y
    ) -> ISO.`32000`.UserSpace.Dy {
        pageTop - y
    }
}

extension ISO.`32000`.`8`.`3`.`2`.`3`.UserSpace.Rectangle {

    public static func fromTopLeft(
        x: ISO.`32000`.UserSpace.X,
        topY: ISO.`32000`.UserSpace.Dy,
        width: ISO.`32000`.UserSpace.Width,
        height: ISO.`32000`.UserSpace.Height,
        pageTop: ISO.`32000`.UserSpace.Y
    ) -> Self {

        let topLeftY: ISO.`32000`.UserSpace.Y = pageTop - topY
        let bottomLeftY: ISO.`32000`.UserSpace.Y =
            topLeftY - height.retag(Space::Space.Displacement.Y<UserSpace>.self)
        return Self(
            x: x,
            y: bottomLeftY,
            width: width,
            height: height
        )
    }

    public func topY(
        pageTop: ISO.`32000`.UserSpace.Y
    ) -> ISO.`32000`.UserSpace.Dy {
        pageTop - ury
    }

    public func topLeftOrigin(
        pageTop: ISO.`32000`.UserSpace.Y
    ) -> (x: ISO.`32000`.UserSpace.X, topY: ISO.`32000`.UserSpace.Dy) {
        (x: llx, topY: pageTop - ury)
    }
}
