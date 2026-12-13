public import Tagged

extension Space::Space.Displacement {
    public enum Y<Space> {}
}

extension Space::Space.Displacement.Y {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Displacement.Y<Space>, Scalar>
}
