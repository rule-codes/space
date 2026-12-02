import Space
import Testing

enum `Spatial Tests` {}

extension `Spatial Tests` {
    @Suite struct `Spatial role boundaries` {
        enum Frame {}
        fileprivate enum OtherFrame {}

        @Test func `coordinate difference preserves its displacement role`() {
            let start = Space::Space.Coordinate.X<Frame>.Value<Int>(-8)
            let end = Space::Space.Coordinate.X<Frame>.Value<Int>(3)
            let delta: Space::Space.Displacement.X<Frame>.Value<Int> = end - start
            #expect(delta.underlying == 11)
            #expect(start + delta == end)
        }

        @Test func `axis and frame tags remain distinct`() {
            #expect(ObjectIdentifier(Space::Space.Coordinate.X<Frame>.self) != ObjectIdentifier(Space::Space.Coordinate.Y<Frame>.self))
            #expect(ObjectIdentifier(Space::Space.Coordinate.X<Frame>.self) != ObjectIdentifier(Space::Space.Coordinate.X<OtherFrame>.self))
            #expect(ObjectIdentifier(Space::Space.Coordinate.X<Frame>.self) != ObjectIdentifier(Space::Space.Displacement.X<Frame>.self))
        }

        @Test func `legacy extents remain signed values`() {
            let offset = Space::Space.Displacement.X<Frame>.Value<Int>(-5)
            let extent: Space::Space.Extent.X<Frame>.Value<Int> = width(offset)
            #expect(extent.underlying == -5)
            #expect((extent - Space::Space.Extent.X<Frame>.Value<Int>(2)).underlying == -7)
        }

        @Test func `dimensional product retains signed measure and exponent`() {
            let length = Space::Space.Measure<1, Frame>.Value<Double>(-3)
            let area: Space::Space.Measure<2, Frame>.Value<Double> = length * length
            let volume: Space::Space.Measure<3, Frame>.Value<Double> = area * length
            #expect(area.underlying == 9)
            #expect(volume.underlying == -27)
        }

        @Test func `area root returns length and follows scalar domain`() {
            let area = Space::Space.Area<Frame>.Value<Double>(25)
            let length: Space::Space.Magnitude<Frame>.Value<Double> = sqrt(area)
            #expect(length.underlying == 5)
            #expect(sqrt(Space::Space.Area<Frame>.Value<Double>(-1)).underlying.isNaN)
        }

        @Test func `fourth axis storage retains role and scalar`() {
            let coordinate = Space::Space.Coordinate.W<Frame>.Value<Int>(9)
            let displacement = Space::Space.Displacement.W<Frame>.Value<Int>(-2)
            #expect(coordinate.underlying == 9)
            #expect(displacement.underlying == -2)
        }
    }
}
