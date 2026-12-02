#if Scale
    public import Scale
    public import Tagged

    @inlinable
    public func * <let N: Int, Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Measure<N, Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Measure<N, Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying * rhs.value)
    }

    @inlinable
    public func * <let N: Int, Space, Scalar: FloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Measure<N, Space>.Value<Scalar>
    ) -> Space::Space.Measure<N, Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.value * rhs.underlying)
    }

    @inlinable
    public func / <let N: Int, Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Measure<N, Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Measure<N, Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying / rhs.value)
    }

    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Area<Space>.Value<Scalar>,
        rhs: Space::Space.Area<Space>.Value<Scalar>
    ) -> Scale<1, Scalar> {
        Scale(lhs.underlying / rhs.underlying)
    }

    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
        rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
    ) -> Scale<1, Scalar> {
        Scale(lhs.underlying / rhs.underlying)
    }

    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
        rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
    ) -> Scale<1, Scalar> {
        Scale(lhs.underlying / rhs.underlying)
    }

    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
        rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
    ) -> Scale<1, Scalar> {
        Scale(lhs.underlying / rhs.underlying)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.X<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying * rhs.value)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.X<Space>.Value<Scalar> {
        ._quantize(lhs.underlying * rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
    ) -> Space::Space.Displacement.X<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.value * rhs.underlying)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Displacement.X<Space>.Value<Scalar>
    ) -> Space::Space.Displacement.X<Space>.Value<Scalar> {
        ._quantize(lhs.value * rhs.underlying, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.X<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying / rhs.value)
    }

    @inlinable
    public func / <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Displacement.X<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.X<Space>.Value<Scalar> {
        ._quantize(lhs.underlying / rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.Y<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying * rhs.value)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.Y<Space>.Value<Scalar> {
        ._quantize(lhs.underlying * rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
    ) -> Space::Space.Displacement.Y<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.value * rhs.underlying)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Displacement.Y<Space>.Value<Scalar>
    ) -> Space::Space.Displacement.Y<Space>.Value<Scalar> {
        ._quantize(lhs.value * rhs.underlying, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.Y<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying / rhs.value)
    }

    @inlinable
    public func / <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Displacement.Y<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.Y<Space>.Value<Scalar> {
        ._quantize(lhs.underlying / rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.Z<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying * rhs.value)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.Z<Space>.Value<Scalar> {
        ._quantize(lhs.underlying * rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
    ) -> Space::Space.Displacement.Z<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.value * rhs.underlying)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Displacement.Z<Space>.Value<Scalar>
    ) -> Space::Space.Displacement.Z<Space>.Value<Scalar> {
        ._quantize(lhs.value * rhs.underlying, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.Z<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying / rhs.value)
    }

    @inlinable
    public func / <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Displacement.Z<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Displacement.Z<Space>.Value<Scalar> {
        ._quantize(lhs.underlying / rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.X<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying * rhs.value)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.X<Space>.Value<Scalar> {
        ._quantize(lhs.underlying * rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Extent.X<Space>.Value<Scalar>
    ) -> Space::Space.Extent.X<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.value * rhs.underlying)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Extent.X<Space>.Value<Scalar>
    ) -> Space::Space.Extent.X<Space>.Value<Scalar> {
        ._quantize(lhs.value * rhs.underlying, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.X<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying / rhs.value)
    }

    @inlinable
    public func / <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Extent.X<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.X<Space>.Value<Scalar> {
        ._quantize(lhs.underlying / rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.Y<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying * rhs.value)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.Y<Space>.Value<Scalar> {
        ._quantize(lhs.underlying * rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
    ) -> Space::Space.Extent.Y<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.value * rhs.underlying)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Extent.Y<Space>.Value<Scalar>
    ) -> Space::Space.Extent.Y<Space>.Value<Scalar> {
        ._quantize(lhs.value * rhs.underlying, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.Y<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying / rhs.value)
    }

    @inlinable
    public func / <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Extent.Y<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.Y<Space>.Value<Scalar> {
        ._quantize(lhs.underlying / rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.Z<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying * rhs.value)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.Z<Space>.Value<Scalar> {
        ._quantize(lhs.underlying * rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
    ) -> Space::Space.Extent.Z<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.value * rhs.underlying)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Extent.Z<Space>.Value<Scalar>
    ) -> Space::Space.Extent.Z<Space>.Value<Scalar> {
        ._quantize(lhs.value * rhs.underlying, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.Z<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying / rhs.value)
    }

    @inlinable
    public func / <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Extent.Z<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Extent.Z<Space>.Value<Scalar> {
        ._quantize(lhs.underlying / rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Magnitude<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Magnitude<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying * rhs.value)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Magnitude<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Magnitude<Space>.Value<Scalar> {
        ._quantize(lhs.underlying * rhs.value, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func * <Space, Scalar: FloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Magnitude<Space>.Value<Scalar>
    ) -> Space::Space.Magnitude<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.value * rhs.underlying)
    }

    @inlinable
    public func * <Space, Scalar: BinaryFloatingPoint>(
        lhs: Scale<1, Scalar>,
        rhs: Space::Space.Magnitude<Space>.Value<Scalar>
    ) -> Space::Space.Magnitude<Space>.Value<Scalar> {
        ._quantize(lhs.value * rhs.underlying, in: Space.self)
    }

    @_disfavoredOverload
    @inlinable
    public func / <Space, Scalar: FloatingPoint>(
        lhs: Space::Space.Magnitude<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Magnitude<Space>.Value<Scalar> {
        Tagged::Tagged(_unchecked: lhs.underlying / rhs.value)
    }

    @inlinable
    public func / <Space, Scalar: BinaryFloatingPoint>(
        lhs: Space::Space.Magnitude<Space>.Value<Scalar>,
        rhs: Scale<1, Scalar>
    ) -> Space::Space.Magnitude<Space>.Value<Scalar> {
        ._quantize(lhs.underlying / rhs.value, in: Space.self)
    }
#endif
