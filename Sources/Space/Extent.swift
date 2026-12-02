extension Space {
    public enum Extent {}
}

extension Space::Space.Extent {
}

extension Space::Space.Extent.X: Spatial {}
extension Space::Space.Extent.Y: Spatial {}
extension Space::Space.Extent.Z: Spatial {}
extension Space::Space.Extent.Vector: Spatial {}
