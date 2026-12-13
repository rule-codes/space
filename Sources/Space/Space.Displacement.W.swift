public import Tagged

extension Space::Space.Displacement {
    public enum W<Space> {}
}

extension Space::Space.Displacement.W {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Displacement.W<Space>, Scalar>
}
