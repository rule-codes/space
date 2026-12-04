public import Tagged

@inlinable
public func sqrt<Space, Scalar: FloatingPoint>(
    _ value: Tagged::Tagged<Space::Space.Area<Space>, Scalar>
) -> Tagged::Tagged<Space::Space.Magnitude<Space>, Scalar> {
    Tagged::Tagged(_unchecked: value.underlying.squareRoot())
}

extension Tagged::Tagged where Tag: Space::Space.Spatial, Underlying: BinaryFloatingPoint {

    /// The value on the grid of the tag's space: snapped to the nearest tick when the space is quantized and the
    /// `Quantizer` trait is enabled, otherwise `value` as it is.
    @inlinable
    public static func quantized(_ value: Underlying) -> Self {
        ._quantize(value, in: Tag.Frame.self)
    }
}
