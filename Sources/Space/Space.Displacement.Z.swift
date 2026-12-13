public import Tagged

extension Space::Space.Displacement {
    public enum Z<Space> {}
}

extension Space::Space.Displacement.Z {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Displacement.Z<Space>, Scalar>
}
