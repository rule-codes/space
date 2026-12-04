extension Space {
    public enum Displacement {}
}

extension Space::Space.Displacement {
}

extension Space::Space.Displacement.X: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Displacement.Y: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Displacement.Z: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Displacement.W: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Displacement.Vector: Space::Space.Spatial {
    public typealias Frame = Space
}
