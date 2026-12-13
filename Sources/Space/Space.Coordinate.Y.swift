public import Tagged

extension Space::Space.Coordinate {
    public enum Y<Space> {}
}

extension Space::Space.Coordinate.Y {
    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Coordinate.Y<Space>, Scalar>
}
