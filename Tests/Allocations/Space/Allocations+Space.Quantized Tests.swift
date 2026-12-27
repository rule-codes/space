#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Space
    import Testing

    enum `Counted Grid`: Quantizable {}

    extension `Counted Grid` {
        typealias Scalar = Double
        static var quantum: Double { 0.01 }
    }

    extension Allocations {
        typealias GridX = Space::Space.Coordinate.X<`Counted Grid`>.Value<Double>

        @Test
        func `Space quantized by hand`() {
            Self.record("Tagged::Tagged.quantized(_:)", expected: 0) { Benchmark.consume(GridX.quantized(1.234)) }
        }

        @Test
        func `Space ticks by hand`() {
            Self.record("Tagged::Tagged.ticks", expected: 0) {
                do throws(Quantizer<Double>.Error) { Benchmark.consume(try GridX.quantized(1.25).ticks) } catch {}
            }
        }

        @Test
        func `Space ticks as by hand`() {
            Self.record("Tagged::Tagged.ticks(as:)", expected: 0) {
                do throws(Quantizer<Double>.Error) { Benchmark.consume(try GridX.quantized(1.25).ticks(as: Int32.self)) } catch {}
            }
        }

        @Test
        func `Space from ticks by hand`() {
            Self.record("Tagged::Tagged.ticks(_:)", expected: 0) {
                do throws(Quantizer<Double>.Error) { Benchmark.consume(try GridX.ticks(125)) } catch {}
            }
        }
    }
#endif
