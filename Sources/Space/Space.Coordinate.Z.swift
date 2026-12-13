public import Tagged

extension Space::Space.Coordinate {
    public enum Z<Space> {}
}

extension Space::Space.Coordinate.Z {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Coordinate.Z<Space>, Scalar>
}
