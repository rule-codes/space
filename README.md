# space

Use this package when single scalar quantities in a coordinate space must not be confused: a position on one axis versus an offset along it, one axis versus another, one frame versus another, a length versus an area.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/space", branch: "main")`
- `.product(name: "Space", package: "space")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Space` (library)

## Traits

- `Quantizer`
- `Scale`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Space

- `Space` (enum)
- `Space.ArcLength` (typealias)
- `Space.Area` (typealias)
- `Space.Circumference` (typealias)
- `Space.Coordinate` (enum)
- `Space.Coordinate.Vector` (enum)
- `Space.Coordinate.Vector.Frame` (typealias)
- `Space.Coordinate.W` (enum)
- `Space.Coordinate.W.Frame` (typealias)
- `Space.Coordinate.W.Value` (typealias)
- `Space.Coordinate.X` (enum)
- `Space.Coordinate.X.Frame` (typealias)
- `Space.Coordinate.X.Value` (typealias)
- `Space.Coordinate.Y` (enum)
- `Space.Coordinate.Y.Frame` (typealias)
- `Space.Coordinate.Y.Value` (typealias)
- `Space.Coordinate.Z` (enum)
- `Space.Coordinate.Z.Frame` (typealias)
- `Space.Coordinate.Z.Value` (typealias)
- `Space.Diameter` (typealias)
- `Space.Displacement` (enum)
- `Space.Displacement.Vector` (enum)
- `Space.Displacement.Vector.Frame` (typealias)
- `Space.Displacement.W` (enum)
- `Space.Displacement.W.Frame` (typealias)
- `Space.Displacement.W.Value` (typealias)
- `Space.Displacement.X` (enum)
- `Space.Displacement.X.Frame` (typealias)
- `Space.Displacement.X.Value` (typealias)
- `Space.Displacement.Y` (enum)
- `Space.Displacement.Y.Frame` (typealias)
- `Space.Displacement.Y.Value` (typealias)
- `Space.Displacement.Z` (enum)
- `Space.Displacement.Z.Frame` (typealias)
- `Space.Displacement.Z.Value` (typealias)
- `Space.Distance` (typealias)
- `Space.Extent` (enum)
- `Space.Extent.Vector` (enum)
- `Space.Extent.Vector.Frame` (typealias)
- `Space.Extent.X` (enum)
- `Space.Extent.X.Frame` (typealias)
- `Space.Extent.X.Value` (typealias)
- `Space.Extent.Y` (enum)
- `Space.Extent.Y.Frame` (typealias)
- `Space.Extent.Y.Value` (typealias)
- `Space.Extent.Z` (enum)
- `Space.Extent.Z.Frame` (typealias)
- `Space.Extent.Z.Value` (typealias)
- `Space.Length` (typealias)
- `Space.Magnitude` (typealias)
- `Space.Measure` (enum)
- `Space.Measure.Frame` (typealias)
- `Space.Measure.Value` (typealias)
- `Space.Perimeter` (typealias)
- `Space.Physical` (enum)
- `Space.Radius` (typealias)
- `Space.Spatial` (protocol)
- `Space.Volume` (typealias)
