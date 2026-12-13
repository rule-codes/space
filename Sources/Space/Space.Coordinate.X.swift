public import Tagged

extension Space::Space.Coordinate {
    public enum X<Space> {}
}

extension Space::Space.Coordinate.X {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Coordinate.X<Space>, Scalar>
}
