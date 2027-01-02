public import Space
public import Tagged

extension Space::Space {
    public enum Laws {}
}

extension Space::Space.Laws {
    @inlinable
    public static func negation<Tag: Space::Space.Spatial, Scalar: SignedNumeric>(
        _ value: Tagged::Tagged<Tag, Scalar>
    ) -> Bool {
        let negated = -value
        return negated.underlying == -value.underlying
            && (-negated).underlying == value.underlying
            && Tagged::Tagged<Tag, Scalar>.zero.underlying == .zero
    }

    @inlinable
    public static func quantization<Tag: Space::Space.Spatial, Scalar: BinaryFloatingPoint>(
        _: Tag.Type,
        _ value: Scalar
    ) -> Bool {
        let once = Tagged::Tagged<Tag, Scalar>.quantized(value)
        return Tagged::Tagged<Tag, Scalar>.quantized(once.underlying).underlying == once.underlying
    }
}
