import Tagged
import Testing

@testable import Space

#if Scale
    import Scale
#endif

enum `Tagged Tests` {}

extension `Tagged Tests` {
    @Suite
    struct `Tagged - Space::Space.Displacement Arithmetic` {
        enum TestSpace {}

        @Test
        func `displacement + displacement`() {
            let dx1: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let dx2: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(20.0)
            let result = dx1 + dx2
            #expect(result == 30.0)
        }

        @Test
        func `displacement - displacement`() {
            let dx1: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(30.0)
            let dx2: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let result = dx1 - dx2
            #expect(result == 20.0)
        }

        @Test
        func `displacement negation`() {
            let dx: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let result = -dx
            #expect(result == -10.0)
        }

        #if Scale
            @Test
            func `displacement scaling by scale`() {
                let dx: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
                let result1 = dx * Scale(2.0)
                let result2 = Scale(2.0) * dx
                #expect(result1 == 20.0)
                #expect(result2 == 20.0)
            }
        #endif

        #if Scale
            @Test
            func `displacement division by scale`() {
                let dx: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
                let result = dx / Scale(2.0)
                #expect(result == 5.0)
            }
        #endif

        #if Scale
            @Test
            func `displacement ratio returns scale`() {
                let dx1: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
                let dx2: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(2.0)
                let ratio: Scale<1, Double> = dx1 / dx2
                #expect(ratio.value == 5.0)
            }
        #endif
    }
}

extension `Tagged Tests` {
    @Suite
    struct `Tagged - Space::Space.Coordinate Space::Space.Displacement Arithmetic` {
        enum TestSpace {}

        @Test
        func `coordinate + displacement = coordinate`() {
            let x: Space::Space.Coordinate.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let dx: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(5.0)
            let result = x + dx
            #expect(result == 15.0)
        }

        @Test
        func `displacement + coordinate = coordinate`() {
            let dx: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(5.0)
            let x: Space::Space.Coordinate.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let result = dx + x
            #expect(result == 15.0)
        }

        @Test
        func `coordinate - displacement = coordinate`() {
            let x: Space::Space.Coordinate.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let dx: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(3.0)
            let result = x - dx
            #expect(result == 7.0)
        }

        @Test
        func `coordinate - coordinate = displacement`() {
            let x1: Space::Space.Coordinate.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let x2: Space::Space.Coordinate.X<TestSpace>.Value<Double> = Tagged::Tagged(7.0)
            let result: Space::Space.Displacement.X<TestSpace>.Value<Double> = x1 - x2
            #expect(result == 3.0)
        }

        @Test
        func `coordinate += displacement (Double, non-quantized space)`() {
            var x: Space::Space.Coordinate.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let dx: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(5.0)
            x += dx
            #expect(x == 15.0)
        }

        @Test
        func `coordinate -= displacement (Double, non-quantized space)`() {
            var x: Space::Space.Coordinate.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let dx: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(3.0)
            x -= dx
            #expect(x == 7.0)
        }

        @Test
        func `coordinate += displacement (Int, plain AdditiveArithmetic space)`() {
            var x: Space::Space.Coordinate.X<TestSpace>.Value<Int> = Tagged::Tagged(10)
            let dx: Space::Space.Displacement.X<TestSpace>.Value<Int> = Tagged::Tagged(5)
            x += dx
            #expect(x == 15)
        }

        @Test
        func `coordinate -= displacement (Int, plain AdditiveArithmetic space)`() {
            var x: Space::Space.Coordinate.X<TestSpace>.Value<Int> = Tagged::Tagged(10)
            let dx: Space::Space.Displacement.X<TestSpace>.Value<Int> = Tagged::Tagged(3)
            x -= dx
            #expect(x == 7)
        }
    }
}

extension `Tagged Tests` {
    @Suite
    struct `Tagged - Space::Space.Magnitude Arithmetic` {
        enum TestSpace {}

        @Test
        func `magnitude + magnitude`() {
            let m1: Space::Space.Magnitude<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let m2: Space::Space.Magnitude<TestSpace>.Value<Double> = Tagged::Tagged(5.0)
            let result = m1 + m2
            #expect(result == 15.0)
        }

        @Test
        func `magnitude - magnitude`() {
            let m1: Space::Space.Magnitude<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let m2: Space::Space.Magnitude<TestSpace>.Value<Double> = Tagged::Tagged(3.0)
            let result = m1 - m2
            #expect(result == 7.0)
        }

        #if Scale
            @Test
            func `magnitude scaling`() {
                let m: Space::Space.Magnitude<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
                let result = m * Scale(2.0)
                #expect(result == 20.0)
            }
        #endif

        @Test
        func `coordinate + magnitude = coordinate`() {
            let x: Space::Space.Coordinate.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let m: Space::Space.Magnitude<TestSpace>.Value<Double> = Tagged::Tagged(5.0)
            let result = x + m
            #expect(result == 15.0)
        }

        @Test
        func `coordinate - magnitude = coordinate`() {
            let x: Space::Space.Coordinate.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let m: Space::Space.Magnitude<TestSpace>.Value<Double> = Tagged::Tagged(3.0)
            let result = x - m
            #expect(result == 7.0)
        }
    }
}

extension `Tagged Tests` {
    @Suite
    struct `Tagged - Dimensional Arithmetic` {
        enum TestSpace {}

        @Test
        func `displacement x displacement = area`() {
            let dx: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(3.0)
            let dy: Space::Space.Displacement.Y<TestSpace>.Value<Double> = Tagged::Tagged(4.0)
            let area: Space::Space.Area<TestSpace>.Value<Double> = dx * dy
            #expect(area == 12.0)
        }

        @Test
        func `area + area`() {
            let a1: Space::Space.Area<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let a2: Space::Space.Area<TestSpace>.Value<Double> = Tagged::Tagged(5.0)
            let result = a1 + a2
            #expect(result == 15.0)
        }

        @Test
        func `area - area`() {
            let a1: Space::Space.Area<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let a2: Space::Space.Area<TestSpace>.Value<Double> = Tagged::Tagged(3.0)
            let result = a1 - a2
            #expect(result == 7.0)
        }

        @Test
        func `area div magnitude = magnitude`() {
            let area: Space::Space.Area<TestSpace>.Value<Double> = Tagged::Tagged(12.0)
            let mag: Space::Space.Magnitude<TestSpace>.Value<Double> = Tagged::Tagged(3.0)
            let result: Space::Space.Magnitude<TestSpace>.Value<Double> = area / mag
            #expect(result == 4.0)
        }
    }
}

extension `Tagged Tests` {
    @Suite
    struct `Tagged - Free Functions` {
        enum TestSpace {}

        @Test
        func `abs function`() {
            let negative: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(-10.0)
            let result = abs(negative)
            #expect(result == 10.0)
        }

        @Test
        func `min free function`() {
            let dx1: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let dx2: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(20.0)
            let result = min(dx1, dx2)
            #expect(result == 10.0)
        }

        @Test
        func `max free function`() {
            let dx1: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(10.0)
            let dx2: Space::Space.Displacement.X<TestSpace>.Value<Double> = Tagged::Tagged(20.0)
            let result = max(dx1, dx2)
            #expect(result == 20.0)
        }
    }
}

extension `Tagged Tests` {
    @Suite
    struct `Tagged - Zero` {
        enum TestSpace {}

        @Test
        func `zero for displacement`() {
            let zero: Space::Space.Displacement.X<TestSpace>.Value<Double> = .zero
            #expect(zero == 0.0)
        }

        @Test
        func `zero for magnitude`() {
            let zero: Space::Space.Magnitude<TestSpace>.Value<Double> = .zero
            #expect(zero == 0.0)
        }
    }
}
