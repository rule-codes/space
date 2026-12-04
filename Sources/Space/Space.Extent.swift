extension Space {
    public enum Extent {}
}

extension Space::Space.Extent {
}

extension Space::Space.Extent.X: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Extent.Y: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Extent.Z: Space::Space.Spatial {
    public typealias Frame = Space
}

extension Space::Space.Extent.Vector: Space::Space.Spatial {
    public typealias Frame = Space
}
