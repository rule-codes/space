extension Space {
    /// Physical space, the space things are in: its unit is the metre, so a measure in it is a length, an area or a
    /// volume of physics in metres, square metres or cubic metres.
    public enum Physical {}
}

extension Space.Physical {
    /// A physical length given in metres.
    @inlinable
    public static func metres<Scalar>(_ scalar: Scalar) -> Space::Space.Magnitude<Space.Physical>.Value<Scalar> {
        Space::Space.Magnitude<Space.Physical>.amount(scalar)
    }
}
