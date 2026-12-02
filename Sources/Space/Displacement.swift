extension Space {
    public enum Displacement {}
}

extension Space::Space.Displacement {
}

extension Space::Space.Displacement.X: Spatial {}
extension Space::Space.Displacement.Y: Spatial {}
extension Space::Space.Displacement.Z: Spatial {}
extension Space::Space.Displacement.W: Spatial {}
extension Space::Space.Displacement.Vector: Spatial {}
