public import Tagged

extension Space::Space.Extent {
    public enum Z<Space> {}
}

extension Space::Space.Extent.Z {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Extent.Z<Space>, Scalar>
}
