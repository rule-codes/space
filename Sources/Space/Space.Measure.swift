public import Tagged

extension Space {
    public enum Measure<let N: Int, Space> {}

    public typealias Magnitude<Space> = Space::Space.Measure<1, Space>

    public typealias Area<Space> = Space::Space.Measure<2, Space>

    public typealias Volume<Space> = Space::Space.Measure<3, Space>

    public typealias Length<Space, Scalar> = Space::Space.Magnitude<Space>.Value<Scalar>

    public typealias Radius<Space, Scalar> = Space::Space.Magnitude<Space>.Value<Scalar>

    public typealias Diameter<Space, Scalar> = Space::Space.Magnitude<Space>.Value<Scalar>

    public typealias Distance<Space, Scalar> = Space::Space.Magnitude<Space>.Value<Scalar>

    public typealias Circumference<Space, Scalar> = Space::Space.Magnitude<Space>.Value<Scalar>

    public typealias Perimeter<Space, Scalar> = Space::Space.Magnitude<Space>.Value<Scalar>

    public typealias ArcLength<Space, Scalar> = Space::Space.Magnitude<Space>.Value<Scalar>
}

extension Space::Space.Measure: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Measure {

    public typealias Value<Scalar> = Tagged::Tagged<Space::Space.Measure<N, Space>, Scalar>
}
