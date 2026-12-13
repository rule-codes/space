#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Space
    import Testing

    enum `Counted Frame` {}

    extension Allocations {
        typealias CoordinateX = Space::Space.Coordinate.X<`Counted Frame`>.Value<Double>
        typealias CoordinateY = Space::Space.Coordinate.Y<`Counted Frame`>.Value<Int>
        typealias CoordinateZ = Space::Space.Coordinate.Z<`Counted Frame`>.Value<Double>
        typealias DisplacementX = Space::Space.Displacement.X<`Counted Frame`>.Value<Double>
        typealias DisplacementY = Space::Space.Displacement.Y<`Counted Frame`>.Value<Int>
        typealias DisplacementZ = Space::Space.Displacement.Z<`Counted Frame`>.Value<Int>
        typealias ExtentX = Space::Space.Extent.X<`Counted Frame`>.Value<Int>
        typealias ExtentY = Space::Space.Extent.Y<`Counted Frame`>.Value<Double>
        typealias Length = Space::Space.Magnitude<`Counted Frame`>.Value<Double>
        typealias Area = Space::Space.Area<`Counted Frame`>.Value<Double>

        @Test
        func `Space coordinate plus displacement by hand`() {
            Self.record("+(_:_:)", expected: 0) { Benchmark.consume(CoordinateX(2) + DisplacementX(3)) }
        }

        @Test
        func `Space coordinate minus coordinate by hand`() {
            Self.record("-(_:_:)", expected: 0) { Benchmark.consume(CoordinateY(9) - CoordinateY(4)) }
        }

        @Test
        func `Space coordinate plus assign by hand`() {
            Self.record("+=(_:_:)", expected: 0) {
                var coordinate = CoordinateZ(1)
                coordinate += Space::Space.Displacement.Z<`Counted Frame`>.Value<Double>(2)
                Benchmark.consume(coordinate)
            }
        }

        @Test
        func `Space displacement minus assign by hand`() {
            Self.record("-=(_:_:)", expected: 0) {
                var displacement = DisplacementY(7)
                displacement -= DisplacementY(2)
                Benchmark.consume(displacement)
            }
        }

        @Test
        func `Space extent comparisons by hand`() {
            Self.record("<(_:_:)", expected: 0) { Benchmark.consume(ExtentX(2) < ExtentX(3)) }
            Self.record("<=(_:_:)", expected: 0) { Benchmark.consume(ExtentX(2) <= ExtentX(3)) }
            Self.record(">(_:_:)", expected: 0) { Benchmark.consume(ExtentX(2) > ExtentX(3)) }
            Self.record(">=(_:_:)", expected: 0) { Benchmark.consume(ExtentX(2) >= ExtentX(3)) }
            Self.record("==(_:_:)", expected: 0) { Benchmark.consume(ExtentX(2) == ExtentX(3)) }
        }

        @Test
        func `Space extent times extent by hand`() {
            Self.record("*(_:_:)", expected: 0) { Benchmark.consume(ExtentY(2) * ExtentY(3)) }
        }

        @Test
        func `Space area over length by hand`() {
            Self.record("/(_:_:)", expected: 0) { Benchmark.consume(Area(12) / Length(3)) }
        }

        @Test
        func `Space length times scale by hand`() {
            Self.record("*(_:_:)", expected: 0) { Benchmark.consume(Length(2) * Scale<1, Double>(1.5)) }
        }

        @Test
        func `Space displacement over scale by hand`() {
            Self.record("/(_:_:)", expected: 0) { Benchmark.consume(DisplacementX(3) / Scale<1, Double>(2)) }
        }

        @Test
        func `Space abs min max by hand`() {
            Self.record("abs(_:)", expected: 0) { Benchmark.consume(abs(DisplacementY(-3))) }
            Self.record("min(_:_:)", expected: 0) { Benchmark.consume(min(ExtentX(2), ExtentX(5))) }
            Self.record("max(_:_:)", expected: 0) { Benchmark.consume(max(ExtentX(2), ExtentX(5))) }
        }

        @Test
        func `Space sqrt by hand`() {
            Self.record("sqrt(_:)", expected: 0) { Benchmark.consume(sqrt(Area(25))) }
        }

        @Test
        func `Space width height depth by hand`() {
            Self.record("width(_:)", expected: 0) { Benchmark.consume(width(DisplacementX(3))) }
            Self.record("height(_:)", expected: 0) { Benchmark.consume(height(DisplacementY(3))) }
            Self.record("depth(_:)", expected: 0) { Benchmark.consume(depth(DisplacementZ(3))) }
        }

        @Test
        func `Space measure dimension by hand`() {
            Self.record("Space::Space.Measure.dimension", expected: 0) {
                Benchmark.consume(Space::Space.Area<`Counted Frame`>.dimension)
            }
        }
    }
#endif
