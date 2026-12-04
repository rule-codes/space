public import Tagged

@inlinable
public func width<Space, Scalar>(
    _ dx: Space::Space.Displacement.X<Space>.Value<Scalar>
) -> Space::Space.Extent.X<Space>.Value<Scalar> {
    dx.retag(Space::Space.Extent.X<Space>.self)
}

@inlinable
public func height<Space, Scalar>(
    _ dy: Space::Space.Displacement.Y<Space>.Value<Scalar>
) -> Space::Space.Extent.Y<Space>.Value<Scalar> {
    dy.retag(Space::Space.Extent.Y<Space>.self)
}

@inlinable
public func depth<Space, Scalar>(
    _ dz: Space::Space.Displacement.Z<Space>.Value<Scalar>
) -> Space::Space.Extent.Z<Space>.Value<Scalar> {
    dz.retag(Space::Space.Extent.Z<Space>.self)
}

extension Tagged::Tagged where Tag: Space::Space.Spatial, Underlying: AdditiveArithmetic {

    /// No extent, or the origin. A measure takes its zero from swift-quantity, which this yields to.
    @_disfavoredOverload
    @inlinable
    public static var zero: Self {
        Self(_unchecked: .zero)
    }
}

extension Tagged::Tagged where Tag: Space::Space.Spatial, Underlying: SignedNumeric {

    @_disfavoredOverload
    @inlinable
    public static prefix func - (value: Self) -> Self {
        value.map { -$0 }
    }
}

@inlinable
public func abs<Tag: Space::Space.Spatial, T: SignedNumeric & Comparable>(
    _ x: Tagged::Tagged<Tag, T>
) -> Tagged::Tagged<Tag, T> {
    x.map { abs($0) }
}

@inlinable
public func min<Tag: Space::Space.Spatial, T: Comparable>(
    _ x: Tagged::Tagged<Tag, T>,
    _ y: Tagged::Tagged<Tag, T>
) -> Tagged::Tagged<Tag, T> {
    x.underlying <= y.underlying ? x : y
}

@inlinable
public func max<Tag: Space::Space.Spatial, T: Comparable>(
    _ x: Tagged::Tagged<Tag, T>,
    _ y: Tagged::Tagged<Tag, T>
) -> Tagged::Tagged<Tag, T> {
    x.underlying >= y.underlying ? x : y
}

@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) -> Space::Space.Displacement.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) -> Space::Space.Displacement.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) -> Space::Space.Displacement.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) -> Space::Space.Displacement.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) -> Space::Space.Displacement.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) -> Space::Space.Displacement.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Displacement.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Displacement.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Displacement.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Displacement.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Displacement.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Displacement.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Magnitude<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Magnitude<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Space::Space.Extent.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Space::Space.Extent.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Space::Space.Extent.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Space::Space.Extent.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) -> Space::Space.Extent.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) -> Space::Space.Extent.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Extent.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Extent.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func < <Space, Scalar: Comparable>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Bool { lhs.underlying < rhs.underlying }

@inlinable
public func < <Space, Scalar: Comparable>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Bool { lhs.underlying < rhs.underlying }

@inlinable
public func <= <Space, Scalar: Comparable>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Bool { lhs.underlying <= rhs.underlying }

@inlinable
public func <= <Space, Scalar: Comparable>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Bool { lhs.underlying <= rhs.underlying }

@inlinable
public func > <Space, Scalar: Comparable>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Bool { lhs.underlying > rhs.underlying }

@inlinable
public func > <Space, Scalar: Comparable>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Bool { lhs.underlying > rhs.underlying }

@inlinable
public func >= <Space, Scalar: Comparable>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Bool { lhs.underlying >= rhs.underlying }

@inlinable
public func >= <Space, Scalar: Comparable>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Bool { lhs.underlying >= rhs.underlying }

@inlinable
public func == <Space, Scalar: Equatable>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Bool { lhs.underlying == rhs.underlying }

@inlinable
public func == <Space, Scalar: Equatable>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Bool { lhs.underlying == rhs.underlying }

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Space::Space.Area<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Measure<1, Space>.Value<Scalar>,
    rhs: Space::Space.Measure<1, Space>.Value<Scalar>
) -> Space::Space.Measure<2, Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Measure<1, Space>.Value<Scalar>,
    rhs: Space::Space.Measure<2, Space>.Value<Scalar>
) -> Space::Space.Measure<3, Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func * <Space, Scalar: Swift::Numeric>(
    lhs: Space::Space.Measure<2, Space>.Value<Scalar>,
    rhs: Space::Space.Measure<1, Space>.Value<Scalar>
) -> Space::Space.Measure<3, Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying * rhs.underlying)
}

@inlinable
public func / <Space, Scalar: FloatingPoint>(
    lhs: Space::Space.Area<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Magnitude<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying / rhs.underlying)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.X<Space>.Value<Scalar>
) -> Space::Space.Displacement.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.X<Space>.Value<Scalar>
) -> Space::Space.Displacement.X<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>
) -> Space::Space.Displacement.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>
) -> Space::Space.Displacement.Y<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>
) -> Space::Space.Displacement.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>
) -> Space::Space.Displacement.Z<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func += <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func -= <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func += <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func -= <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func += <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func -= <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Magnitude<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Magnitude<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Magnitude<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Magnitude<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Magnitude<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Magnitude<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func += <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func -= <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func += <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func -= <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func += <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func -= <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Magnitude<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.X<Space>.Value<Scalar>
) -> Space::Space.Coordinate.X<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Y<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Y<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func - <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying - rhs.underlying)
}

@inlinable
public func - <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func + <Space, Scalar: AdditiveArithmetic>(
    lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    Tagged::Tagged(_unchecked: lhs.underlying + rhs.underlying)
}

@inlinable
public func + <Space, Scalar: BinaryFloatingPoint>(
    lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Coordinate.Z<Space>.Value<Scalar>
) -> Space::Space.Coordinate.Z<Space>.Value<Scalar> {
    ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func += <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func -= <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.X<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.X<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func += <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func -= <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Y<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func += <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) {
    lhs = lhs + rhs
}

@inlinable
public func += <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying + rhs.underlying, in: Space.self)
}

@_disfavoredOverload
@inlinable
public func -= <Space, Scalar: AdditiveArithmetic>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) {
    lhs = lhs - rhs
}

@inlinable
public func -= <Space, Scalar: BinaryFloatingPoint>(
    lhs: inout Space::Space.Coordinate.Z<Space>.Value<Scalar>,
    rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
) {
    lhs = ._quantize(lhs.underlying - rhs.underlying, in: Space.self)
}
