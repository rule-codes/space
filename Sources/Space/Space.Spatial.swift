extension Space {
    public protocol Spatial {
        associatedtype Frame
    }
}

@available(*, deprecated, renamed: "Space.Spatial")
public typealias Spatial = Space::Space.Spatial
