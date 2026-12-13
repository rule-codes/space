public import Tagged

extension Space::Space.Displacement {
    public enum X<Space> {}
}

extension Space::Space.Displacement.X {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Displacement.X<Space>, Scalar>
}
