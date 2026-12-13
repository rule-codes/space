public import Tagged

@inlinable
public func sqrt<Space, Scalar: FloatingPoint>(
    _ value: Tagged::Tagged<Space::Space.Area<Space>, Scalar>
) -> Tagged::Tagged<Space::Space.Magnitude<Space>, Scalar> {
    Tagged::Tagged(_unchecked: value.underlying.squareRoot())
}
