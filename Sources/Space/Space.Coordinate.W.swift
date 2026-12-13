public import Tagged

extension Space::Space.Coordinate {
    public enum W<Space> {}
}

extension Space::Space.Coordinate.W {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Coordinate.W<Space>, Scalar>
}
