public import Tagged

@inlinable
public func sqrt<Space, Scalar: FloatingPoint>(
    _ value: Tagged::Tagged<Space::Space.Area<Space>, Scalar>
) -> Tagged::Tagged<Space::Space.Magnitude<Space>, Scalar> {
    Tagged::Tagged(_unchecked: value.underlying.squareRoot())
}

extension Tagged::Tagged where Tag: Space::Space.Spatial, Underlying: BinaryFloatingPoint {

    @inlinable
    public static func quantized(_ value: Underlying) -> Self {
        ._quantize(value, in: Tag.Frame.self)
    }

    @available(*, deprecated, message: "rewrite: Tagged.quantized($0)")
    @inlinable
    public init(_ value: Underlying) {
        self = .quantized(value)
    }
}
