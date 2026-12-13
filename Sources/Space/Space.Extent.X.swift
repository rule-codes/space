public import Tagged

extension Space::Space.Extent {
    public enum X<Space> {}
}

extension Space::Space.Extent.X {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Extent.X<Space>, Scalar>
}
