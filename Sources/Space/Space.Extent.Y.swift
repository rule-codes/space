public import Tagged

extension Space::Space.Extent {
    public enum Y<Space> {}
}

extension Space::Space.Extent.Y {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Extent.Y<Space>, Scalar>
}
