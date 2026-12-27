import Space
import Testing

@Suite struct `Tagged+Arithmetic Tests` {
    private enum Frame {}

    @Test func `X displacements add, subtract and multiply into an area`() {
        let seven: Space::Space.Displacement.X<Frame>.Value<Int> = 7
        let three: Space::Space.Displacement.X<Frame>.Value<Int> = 3
        #expect((seven + three).underlying == 10)
        #expect((seven - three).underlying == 4)
        let square: Space::Space.Area<Frame>.Value<Int> = seven * three
        #expect(square.underlying == 21)
        var total = seven
        total += three
        #expect(total.underlying == 10)
        total -= seven
        #expect(total.underlying == 3)
    }

    @Test func `Y displacements add, subtract and multiply into an area`() {
        let seven: Space::Space.Displacement.Y<Frame>.Value<Int> = 7
        let three: Space::Space.Displacement.Y<Frame>.Value<Int> = 3
        #expect((seven + three).underlying == 10)
        #expect((seven - three).underlying == 4)
        let square: Space::Space.Area<Frame>.Value<Int> = seven * three
        #expect(square.underlying == 21)
        var total = seven
        total += three
        #expect(total.underlying == 10)
        total -= seven
        #expect(total.underlying == 3)
    }

    @Test func `Z displacements add, subtract and multiply into an area`() {
        let seven: Space::Space.Displacement.Z<Frame>.Value<Int> = 7
        let three: Space::Space.Displacement.Z<Frame>.Value<Int> = 3
        #expect((seven + three).underlying == 10)
        #expect((seven - three).underlying == 4)
        let square: Space::Space.Area<Frame>.Value<Int> = seven * three
        #expect(square.underlying == 21)
        var total = seven
        total += three
        #expect(total.underlying == 10)
        total -= seven
        #expect(total.underlying == 3)
    }

    @Test func `Displacements along two axes multiply into an area in either order`() {
        let x: Space::Space.Displacement.X<Frame>.Value<Int> = 2
        let y: Space::Space.Displacement.Y<Frame>.Value<Int> = 3
        let z: Space::Space.Displacement.Z<Frame>.Value<Int> = 5
        let products: [Space::Space.Area<Frame>.Value<Int>] = [x * y, y * x, x * z, z * x, y * z, z * y]
        #expect(products.map(\.underlying) == [6, 6, 10, 10, 15, 15])
    }

    @Test func `X extents add, subtract and multiply into an area`() {
        let seven: Space::Space.Extent.X<Frame>.Value<Int> = 7
        let three: Space::Space.Extent.X<Frame>.Value<Int> = 3
        #expect((seven + three).underlying == 10)
        #expect((seven - three).underlying == 4)
        let square: Space::Space.Area<Frame>.Value<Int> = seven * three
        #expect(square.underlying == 21)
        var total = seven
        total += three
        #expect(total.underlying == 10)
        total -= seven
        #expect(total.underlying == 3)
    }

    @Test func `Y extents add, subtract and multiply into an area`() {
        let seven: Space::Space.Extent.Y<Frame>.Value<Int> = 7
        let three: Space::Space.Extent.Y<Frame>.Value<Int> = 3
        #expect((seven + three).underlying == 10)
        #expect((seven - three).underlying == 4)
        let square: Space::Space.Area<Frame>.Value<Int> = seven * three
        #expect(square.underlying == 21)
        var total = seven
        total += three
        #expect(total.underlying == 10)
        total -= seven
        #expect(total.underlying == 3)
    }

    @Test func `Z extents add, subtract and multiply into an area`() {
        let seven: Space::Space.Extent.Z<Frame>.Value<Int> = 7
        let three: Space::Space.Extent.Z<Frame>.Value<Int> = 3
        #expect((seven + three).underlying == 10)
        #expect((seven - three).underlying == 4)
        let square: Space::Space.Area<Frame>.Value<Int> = seven * three
        #expect(square.underlying == 21)
        var total = seven
        total += three
        #expect(total.underlying == 10)
        total -= seven
        #expect(total.underlying == 3)
    }

    @Test func `Extents along two axes multiply into an area in either order`() {
        let x: Space::Space.Extent.X<Frame>.Value<Int> = 2
        let y: Space::Space.Extent.Y<Frame>.Value<Int> = 3
        let z: Space::Space.Extent.Z<Frame>.Value<Int> = 5
        let products: [Space::Space.Area<Frame>.Value<Int>] = [x * y, y * x, x * z, z * x, y * z, z * y]
        #expect(products.map(\.underlying) == [6, 6, 10, 10, 15, 15])
    }

    @Test func `The difference of two X coordinates is the displacement between them`() {
        let start: Space::Space.Coordinate.X<Frame>.Value<Int> = 10
        let end: Space::Space.Coordinate.X<Frame>.Value<Int> = 4
        let offset: Space::Space.Displacement.X<Frame>.Value<Int> = end - start
        #expect(offset.underlying == -6)
    }

    @Test func `A displacement moves an X coordinate`() {
        let start: Space::Space.Coordinate.X<Frame>.Value<Int> = 10
        let step: Space::Space.Displacement.X<Frame>.Value<Int> = 3
        #expect((start + step).underlying == 13)
        #expect((step + start).underlying == 13)
        #expect((start - step).underlying == 7)
        var moved = start
        moved += step
        #expect(moved.underlying == 13)
        moved -= step
        #expect(moved.underlying == 10)
    }

    @Test func `An extent moves an X coordinate`() {
        let start: Space::Space.Coordinate.X<Frame>.Value<Int> = 10
        let step: Space::Space.Extent.X<Frame>.Value<Int> = 3
        #expect((start + step).underlying == 13)
        #expect((step + start).underlying == 13)
        #expect((start - step).underlying == 7)
        var moved = start
        moved += step
        #expect(moved.underlying == 13)
        moved -= step
        #expect(moved.underlying == 10)
    }

    @Test func `A length moves an X coordinate`() {
        let start: Space::Space.Coordinate.X<Frame>.Value<Int> = 10
        let step: Space::Space.Magnitude<Frame>.Value<Int> = 3
        #expect((start + step).underlying == 13)
        #expect((step + start).underlying == 13)
        #expect((start - step).underlying == 7)
        var moved = start
        moved += step
        #expect(moved.underlying == 13)
        moved -= step
        #expect(moved.underlying == 10)
    }

    @Test func `The difference of two Y coordinates is the displacement between them`() {
        let start: Space::Space.Coordinate.Y<Frame>.Value<Int> = 10
        let end: Space::Space.Coordinate.Y<Frame>.Value<Int> = 4
        let offset: Space::Space.Displacement.Y<Frame>.Value<Int> = end - start
        #expect(offset.underlying == -6)
    }

    @Test func `A displacement moves a Y coordinate`() {
        let start: Space::Space.Coordinate.Y<Frame>.Value<Int> = 10
        let step: Space::Space.Displacement.Y<Frame>.Value<Int> = 3
        #expect((start + step).underlying == 13)
        #expect((step + start).underlying == 13)
        #expect((start - step).underlying == 7)
        var moved = start
        moved += step
        #expect(moved.underlying == 13)
        moved -= step
        #expect(moved.underlying == 10)
    }

    @Test func `An extent moves a Y coordinate`() {
        let start: Space::Space.Coordinate.Y<Frame>.Value<Int> = 10
        let step: Space::Space.Extent.Y<Frame>.Value<Int> = 3
        #expect((start + step).underlying == 13)
        #expect((step + start).underlying == 13)
        #expect((start - step).underlying == 7)
        var moved = start
        moved += step
        #expect(moved.underlying == 13)
        moved -= step
        #expect(moved.underlying == 10)
    }

    @Test func `A length moves a Y coordinate`() {
        let start: Space::Space.Coordinate.Y<Frame>.Value<Int> = 10
        let step: Space::Space.Magnitude<Frame>.Value<Int> = 3
        #expect((start + step).underlying == 13)
        #expect((step + start).underlying == 13)
        #expect((start - step).underlying == 7)
        var moved = start
        moved += step
        #expect(moved.underlying == 13)
        moved -= step
        #expect(moved.underlying == 10)
    }

    @Test func `The difference of two Z coordinates is the displacement between them`() {
        let start: Space::Space.Coordinate.Z<Frame>.Value<Int> = 10
        let end: Space::Space.Coordinate.Z<Frame>.Value<Int> = 4
        let offset: Space::Space.Displacement.Z<Frame>.Value<Int> = end - start
        #expect(offset.underlying == -6)
    }

    @Test func `A displacement moves a Z coordinate`() {
        let start: Space::Space.Coordinate.Z<Frame>.Value<Int> = 10
        let step: Space::Space.Displacement.Z<Frame>.Value<Int> = 3
        #expect((start + step).underlying == 13)
        #expect((step + start).underlying == 13)
        #expect((start - step).underlying == 7)
        var moved = start
        moved += step
        #expect(moved.underlying == 13)
        moved -= step
        #expect(moved.underlying == 10)
    }

    @Test func `An extent moves a Z coordinate`() {
        let start: Space::Space.Coordinate.Z<Frame>.Value<Int> = 10
        let step: Space::Space.Extent.Z<Frame>.Value<Int> = 3
        #expect((start + step).underlying == 13)
        #expect((step + start).underlying == 13)
        #expect((start - step).underlying == 7)
        var moved = start
        moved += step
        #expect(moved.underlying == 13)
        moved -= step
        #expect(moved.underlying == 10)
    }

    @Test func `A length moves a Z coordinate`() {
        let start: Space::Space.Coordinate.Z<Frame>.Value<Int> = 10
        let step: Space::Space.Magnitude<Frame>.Value<Int> = 3
        #expect((start + step).underlying == 13)
        #expect((step + start).underlying == 13)
        #expect((start - step).underlying == 7)
        var moved = start
        moved += step
        #expect(moved.underlying == 13)
        moved -= step
        #expect(moved.underlying == 10)
    }

    @Test func `Width, height and depth keep a displacement's signed value`() {
        let dx: Space::Space.Displacement.X<Frame>.Value<Int> = -2
        let dy: Space::Space.Displacement.Y<Frame>.Value<Int> = -3
        let dz: Space::Space.Displacement.Z<Frame>.Value<Int> = -5
        #expect(width(dx).underlying == -2)
        #expect(height(dy).underlying == -3)
        #expect(depth(dz).underlying == -5)
    }

    @Test func `A width compares with a height by value`() {
        let width: Space::Space.Extent.X<Frame>.Value<Int> = 2
        let equal: Space::Space.Extent.Y<Frame>.Value<Int> = 2
        let taller: Space::Space.Extent.Y<Frame>.Value<Int> = 3
        #expect([width < taller, width < equal, taller < width] == [true, false, false])
        #expect([width <= taller, width <= equal, equal <= width, taller <= width] == [true, true, true, false])
        #expect([taller > width, equal > width, width > taller] == [true, false, false])
        #expect([taller >= width, equal >= width, width >= equal, width >= taller] == [true, true, true, false])
        #expect([width == equal, equal == width, width == taller, taller == width] == [true, true, false, false])
        let shorter: Space::Space.Extent.Y<Frame>.Value<Int> = 1
        #expect(shorter < width)
        #expect(width > shorter)
    }

    @Test func `A length times an area is a volume`() {
        let length: Space::Space.Magnitude<Frame>.Value<Int> = 2
        let area: Space::Space.Area<Frame>.Value<Int> = 3
        let volume: Space::Space.Volume<Frame>.Value<Int> = length * area
        #expect(volume.underlying == 6)
    }
}

#if Quantizer
    extension `Tagged+Arithmetic Tests` {
        private enum Grid: Quantizable {
            typealias Scalar = Double
            static var quantum: Double { 0.25 }
        }

        @Test func `The difference of two X coordinates on a grid lies on the grid`() {
            let start: Space::Space.Coordinate.X<Grid>.Value<Double> = 0.3
            let end: Space::Space.Coordinate.X<Grid>.Value<Double> = 1
            let offset: Space::Space.Displacement.X<Grid>.Value<Double> = end - start
            #expect(offset.underlying == 0.75)
        }

        @Test func `A displacement moves an X coordinate to the nearest point of the grid`() {
            let start: Space::Space.Coordinate.X<Grid>.Value<Double> = 1
            let step: Space::Space.Displacement.X<Grid>.Value<Double> = 0.3
            #expect((start + step).underlying == 1.25)
            #expect((step + start).underlying == 1.25)
            #expect((start - step).underlying == 0.75)
            var moved = start
            moved += step
            #expect(moved.underlying == 1.25)
            moved -= step
            #expect(moved.underlying == 1)
        }

        @Test func `An extent moves an X coordinate to the nearest point of the grid`() {
            let start: Space::Space.Coordinate.X<Grid>.Value<Double> = 1
            let step: Space::Space.Extent.X<Grid>.Value<Double> = 0.3
            #expect((start + step).underlying == 1.25)
            #expect((step + start).underlying == 1.25)
            #expect((start - step).underlying == 0.75)
            var moved = start
            moved += step
            #expect(moved.underlying == 1.25)
            moved -= step
            #expect(moved.underlying == 1)
        }

        @Test func `A length moves an X coordinate to the nearest point of the grid`() {
            let start: Space::Space.Coordinate.X<Grid>.Value<Double> = 1
            let step: Space::Space.Magnitude<Grid>.Value<Double> = 0.3
            #expect((start + step).underlying == 1.25)
            #expect((step + start).underlying == 1.25)
            #expect((start - step).underlying == 0.75)
            var moved = start
            moved += step
            #expect(moved.underlying == 1.25)
            moved -= step
            #expect(moved.underlying == 1)
        }

        @Test func `The difference of two Y coordinates on a grid lies on the grid`() {
            let start: Space::Space.Coordinate.Y<Grid>.Value<Double> = 0.3
            let end: Space::Space.Coordinate.Y<Grid>.Value<Double> = 1
            let offset: Space::Space.Displacement.Y<Grid>.Value<Double> = end - start
            #expect(offset.underlying == 0.75)
        }

        @Test func `A displacement moves a Y coordinate to the nearest point of the grid`() {
            let start: Space::Space.Coordinate.Y<Grid>.Value<Double> = 1
            let step: Space::Space.Displacement.Y<Grid>.Value<Double> = 0.3
            #expect((start + step).underlying == 1.25)
            #expect((step + start).underlying == 1.25)
            #expect((start - step).underlying == 0.75)
            var moved = start
            moved += step
            #expect(moved.underlying == 1.25)
            moved -= step
            #expect(moved.underlying == 1)
        }

        @Test func `An extent moves a Y coordinate to the nearest point of the grid`() {
            let start: Space::Space.Coordinate.Y<Grid>.Value<Double> = 1
            let step: Space::Space.Extent.Y<Grid>.Value<Double> = 0.3
            #expect((start + step).underlying == 1.25)
            #expect((step + start).underlying == 1.25)
            #expect((start - step).underlying == 0.75)
            var moved = start
            moved += step
            #expect(moved.underlying == 1.25)
            moved -= step
            #expect(moved.underlying == 1)
        }

        @Test func `A length moves a Y coordinate to the nearest point of the grid`() {
            let start: Space::Space.Coordinate.Y<Grid>.Value<Double> = 1
            let step: Space::Space.Magnitude<Grid>.Value<Double> = 0.3
            #expect((start + step).underlying == 1.25)
            #expect((step + start).underlying == 1.25)
            #expect((start - step).underlying == 0.75)
            var moved = start
            moved += step
            #expect(moved.underlying == 1.25)
            moved -= step
            #expect(moved.underlying == 1)
        }

        @Test func `The difference of two Z coordinates on a grid lies on the grid`() {
            let start: Space::Space.Coordinate.Z<Grid>.Value<Double> = 0.3
            let end: Space::Space.Coordinate.Z<Grid>.Value<Double> = 1
            let offset: Space::Space.Displacement.Z<Grid>.Value<Double> = end - start
            #expect(offset.underlying == 0.75)
        }

        @Test func `A displacement moves a Z coordinate to the nearest point of the grid`() {
            let start: Space::Space.Coordinate.Z<Grid>.Value<Double> = 1
            let step: Space::Space.Displacement.Z<Grid>.Value<Double> = 0.3
            #expect((start + step).underlying == 1.25)
            #expect((step + start).underlying == 1.25)
            #expect((start - step).underlying == 0.75)
            var moved = start
            moved += step
            #expect(moved.underlying == 1.25)
            moved -= step
            #expect(moved.underlying == 1)
        }

        @Test func `An extent moves a Z coordinate to the nearest point of the grid`() {
            let start: Space::Space.Coordinate.Z<Grid>.Value<Double> = 1
            let step: Space::Space.Extent.Z<Grid>.Value<Double> = 0.3
            #expect((start + step).underlying == 1.25)
            #expect((step + start).underlying == 1.25)
            #expect((start - step).underlying == 0.75)
            var moved = start
            moved += step
            #expect(moved.underlying == 1.25)
            moved -= step
            #expect(moved.underlying == 1)
        }

        @Test func `A length moves a Z coordinate to the nearest point of the grid`() {
            let start: Space::Space.Coordinate.Z<Grid>.Value<Double> = 1
            let step: Space::Space.Magnitude<Grid>.Value<Double> = 0.3
            #expect((start + step).underlying == 1.25)
            #expect((step + start).underlying == 1.25)
            #expect((start - step).underlying == 0.75)
            var moved = start
            moved += step
            #expect(moved.underlying == 1.25)
            moved -= step
            #expect(moved.underlying == 1)
        }
    }
#endif
