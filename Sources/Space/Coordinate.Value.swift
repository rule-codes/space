public import Tagged

extension Space::Space.Coordinate.X {

    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Coordinate.X<Space>, Scalar>
}

extension Space::Space.Coordinate.Y {

    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Coordinate.Y<Space>, Scalar>
}

extension Space::Space.Coordinate.Z {

    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Coordinate.Z<Space>, Scalar>
}

extension Space::Space.Coordinate.W {

    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Coordinate.W<Space>, Scalar>
}
