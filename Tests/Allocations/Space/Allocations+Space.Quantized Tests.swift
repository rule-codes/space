#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Space
    import Testing

    enum CountedGrid: Quantizable {}

    extension CountedGrid {
        typealias Scalar = Double
        static var quantum: Double { 0.01 }
    }

    extension Allocations {
        typealias GridX = Space::Space.Coordinate.X<CountedGrid>.Value<Double>

        @Test
        func `Space quantized by hand`() {
            Self.record("Tagged::Tagged.quantized(_:)", expected: 0) { Benchmark.consume(GridX.quantized(1.234)) }
        }

        @Test
        func `Space ticks by hand`() {
            Self.record("Tagged::Tagged.ticks", expected: 0) { Benchmark.consume(GridX.quantized(1.25).ticks) }
        }

        @Test
        func `Space ticks as by hand`() {
            Self.record("Tagged::Tagged.ticks(as:)", expected: 0) {
                Benchmark.consume(try? GridX.quantized(1.25).ticks(as: Int32.self))
            }
        }

        @Test
        func `Space from ticks by hand`() {
            Self.record("Tagged::Tagged.ticks(_:)", expected: 0) { Benchmark.consume(GridX.ticks(125)) }
        }
    }
#endif
