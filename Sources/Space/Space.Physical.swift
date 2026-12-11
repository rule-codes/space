extension Space {
    public enum Physical {}
}

extension Space.Physical {
    @inlinable
    public static func metres<Scalar>(_ scalar: Scalar) -> Space::Space.Magnitude<Space.Physical>.Value<Scalar> {
        Space::Space.Magnitude<Space.Physical>.amount(scalar)
    }
}
