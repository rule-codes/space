#if Quantizer
    import Quantizer
    import Space
    import Tagged
    import Testing

    private enum WideGrid: Quantizable {}

    extension WideGrid {
        static var quantum: Double { 1 }
    }

    private enum FineGrid: Quantizable {}

    extension FineGrid {
        static var quantum: Double { 0x1p-10 }
    }

    private enum HugeGrid: Quantizable {}

    extension HugeGrid {
        static var quantum: Double { 0x1p1023 }
    }

    private enum NoGrid: Quantizable {}

    extension NoGrid {
        static var quantum: Double { 0 }
    }

    enum `Quantizer Integration Tests` {}

    extension `Quantizer Integration Tests` {
        @Suite struct `Spatial values use explicit grid quantization` {
            @Test func `Spatial values have no implicit machine tick bound`() throws {
                let value = Space::Space.Coordinate.X<WideGrid>.Value<Double>.quantized(0x1p80)
                #expect(value.underlying == 0x1p80)
                #expect(try value.ticks(as: UInt128.self) == UInt128(1) << 80)
                #expect(throws: Quantizer<Double>.Error.outOfRange) { try value.ticks(as: Int64.self) }
                #expect(throws: Quantizer<Double>.Error.outOfRange) { try value.ticks }
            }

            @Test func `Infinity and not-a-number pass through a grid as they pass through a sum`() {
                typealias X = Space::Space.Coordinate.X<WideGrid>.Value<Double>
                typealias Step = Space::Space.Displacement.X<WideGrid>.Value<Double>
                #expect(X.quantized(.infinity).underlying == .infinity)
                #expect((X(1) + Step(-.infinity)).underlying == -.infinity)
                #expect((X(.infinity) - Step(.infinity)).underlying.isNaN)
                #expect(throws: Quantizer<Double>.Error.nonfinite) { try X(.infinity).ticks }
            }

            @Test func `A value whose tick number is too large to represent already lies on the grid`() {
                typealias X = Space::Space.Coordinate.X<FineGrid>.Value<Double>
                let largest = Double.greatestFiniteMagnitude
                #expect(X.quantized(largest).underlying == largest)
                #expect(X.quantized(-largest).underlying == -largest)
                #expect(X.quantized(largest / 1024).underlying == largest / 1024)
            }

            @Test func `A value nearest to a grid line past the largest number becomes infinite`() {
                typealias X = Space::Space.Coordinate.X<HugeGrid>.Value<Double>
                #expect(X.quantized(0x1.4p1023).underlying == 0x1p1023)
                #expect(X.quantized(0x1.8p1023).underlying == .infinity)
                #expect(X.quantized(-0x1.8p1023).underlying == -.infinity)
            }

            @Test func `A space without a usable quantum leaves its values as they are and has no ticks`() {
                typealias X = Space::Space.Coordinate.X<NoGrid>.Value<Double>
                #expect(X.quantized(1.3).underlying == 1.3)
                #expect(throws: Quantizer<Double>.Error.invalidQuantum) { try X(1.3).ticks }
                #expect(throws: Quantizer<Double>.Error.invalidQuantum) { try X.ticks(1) }
            }

            @Test func `A tick past the largest number has no value`() throws {
                typealias X = Space::Space.Coordinate.X<HugeGrid>.Value<Double>
                #expect(try X.ticks(-1).underlying == -0x1p1023)
                #expect(throws: Quantizer<Double>.Error.outOfRange) { try X.ticks(2) }
            }
        }
    }
#endif
