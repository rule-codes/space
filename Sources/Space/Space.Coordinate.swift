extension Space {
    public enum Coordinate {}
}

extension Space::Space.Coordinate {
}

extension Space::Space.Coordinate.X: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Coordinate.Y: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Coordinate.Z: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Coordinate.W: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Coordinate.Vector: Space::Space.Spatial {
    public typealias Frame = Space
}
