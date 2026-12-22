#if Scale
    import Scale
    import Space
    import Testing

    @Suite struct `Tagged+Scale Tests` {
        private enum Frame {}

        private func scaled<Scalar: FloatingPoint>(_ value: Space::Space.Displacement.X<Frame>.Value<Scalar>, by factor: Scale<1, Scalar>) -> [Space::Space.Displacement.X<Frame>.Value<Scalar>] {
            [value * factor, factor * value, value / factor]
        }

        private func scaled<Scalar: FloatingPoint>(_ value: Space::Space.Displacement.Y<Frame>.Value<Scalar>, by factor: Scale<1, Scalar>) -> [Space::Space.Displacement.Y<Frame>.Value<Scalar>] {
            [value * factor, factor * value, value / factor]
        }

        private func scaled<Scalar: FloatingPoint>(_ value: Space::Space.Displacement.Z<Frame>.Value<Scalar>, by factor: Scale<1, Scalar>) -> [Space::Space.Displacement.Z<Frame>.Value<Scalar>] {
            [value * factor, factor * value, value / factor]
        }

        private func scaled<Scalar: FloatingPoint>(_ value: Space::Space.Extent.X<Frame>.Value<Scalar>, by factor: Scale<1, Scalar>) -> [Space::Space.Extent.X<Frame>.Value<Scalar>] {
            [value * factor, factor * value, value / factor]
        }

        private func scaled<Scalar: FloatingPoint>(_ value: Space::Space.Extent.Y<Frame>.Value<Scalar>, by factor: Scale<1, Scalar>) -> [Space::Space.Extent.Y<Frame>.Value<Scalar>] {
            [value * factor, factor * value, value / factor]
        }

        private func scaled<Scalar: FloatingPoint>(_ value: Space::Space.Extent.Z<Frame>.Value<Scalar>, by factor: Scale<1, Scalar>) -> [Space::Space.Extent.Z<Frame>.Value<Scalar>] {
            [value * factor, factor * value, value / factor]
        }

        @Test func `An X displacement of any floating-point scalar scales by a factor from either side`() {
            let value: Space::Space.Displacement.X<Frame>.Value<Double> = 6
            #expect(scaled(value, by: Scale(2)).map(\.underlying) == [12, 12, 3])
        }

        @Test func `A Y displacement of any floating-point scalar scales by a factor from either side`() {
            let value: Space::Space.Displacement.Y<Frame>.Value<Double> = 6
            #expect(scaled(value, by: Scale(2)).map(\.underlying) == [12, 12, 3])
        }

        @Test func `A Z displacement of any floating-point scalar scales by a factor from either side`() {
            let value: Space::Space.Displacement.Z<Frame>.Value<Double> = 6
            #expect(scaled(value, by: Scale(2)).map(\.underlying) == [12, 12, 3])
        }

        @Test func `An X extent of any floating-point scalar scales by a factor from either side`() {
            let value: Space::Space.Extent.X<Frame>.Value<Double> = 6
            #expect(scaled(value, by: Scale(2)).map(\.underlying) == [12, 12, 3])
        }

        @Test func `A Y extent of any floating-point scalar scales by a factor from either side`() {
            let value: Space::Space.Extent.Y<Frame>.Value<Double> = 6
            #expect(scaled(value, by: Scale(2)).map(\.underlying) == [12, 12, 3])
        }

        @Test func `A Z extent of any floating-point scalar scales by a factor from either side`() {
            let value: Space::Space.Extent.Z<Frame>.Value<Double> = 6
            #expect(scaled(value, by: Scale(2)).map(\.underlying) == [12, 12, 3])
        }

        @Test func `The ratio of two X displacements is a scale`() {
            let whole: Space::Space.Displacement.X<Frame>.Value<Double> = 6
            let part: Space::Space.Displacement.X<Frame>.Value<Double> = 4
            let ratio: Scale<1, Double> = whole / part
            #expect(ratio.value == 1.5)
        }

        @Test func `The ratio of two Y displacements is a scale`() {
            let whole: Space::Space.Displacement.Y<Frame>.Value<Double> = 6
            let part: Space::Space.Displacement.Y<Frame>.Value<Double> = 4
            let ratio: Scale<1, Double> = whole / part
            #expect(ratio.value == 1.5)
        }

        @Test func `The ratio of two Z displacements is a scale`() {
            let whole: Space::Space.Displacement.Z<Frame>.Value<Double> = 6
            let part: Space::Space.Displacement.Z<Frame>.Value<Double> = 4
            let ratio: Scale<1, Double> = whole / part
            #expect(ratio.value == 1.5)
        }

        @Test func `An area scales by a factor from either side, and two areas have a ratio`() {
            let area: Space::Space.Area<Frame>.Value<Double> = 6
            let factor: Scale<1, Double> = Scale(4)
            #expect((area * factor).underlying == 24)
            #expect((factor * area).underlying == 24)
            #expect((area / factor).underlying == 1.5)
            let part: Space::Space.Area<Frame>.Value<Double> = 4
            let ratio: Scale<1, Double> = area / part
            #expect(ratio.value == 1.5)
        }
    }

    #if Quantizer
        extension `Tagged+Scale Tests` {
            private enum Grid: Quantizable {
                typealias Scalar = Double
                static var quantum: Double { 0.25 }
            }

            @Test func `An X displacement on a grid scales to the nearest point of the grid`() {
                let value: Space::Space.Displacement.X<Grid>.Value<Double> = 1
                let factor: Scale<1, Double> = Scale(0.3)
                #expect((value * factor).underlying == 0.25)
                #expect((factor * value).underlying == 0.25)
                #expect((value / factor).underlying == 3.25)
            }

            @Test func `A Y displacement on a grid scales to the nearest point of the grid`() {
                let value: Space::Space.Displacement.Y<Grid>.Value<Double> = 1
                let factor: Scale<1, Double> = Scale(0.3)
                #expect((value * factor).underlying == 0.25)
                #expect((factor * value).underlying == 0.25)
                #expect((value / factor).underlying == 3.25)
            }

            @Test func `A Z displacement on a grid scales to the nearest point of the grid`() {
                let value: Space::Space.Displacement.Z<Grid>.Value<Double> = 1
                let factor: Scale<1, Double> = Scale(0.3)
                #expect((value * factor).underlying == 0.25)
                #expect((factor * value).underlying == 0.25)
                #expect((value / factor).underlying == 3.25)
            }

            @Test func `An X extent on a grid scales to the nearest point of the grid`() {
                let value: Space::Space.Extent.X<Grid>.Value<Double> = 1
                let factor: Scale<1, Double> = Scale(0.3)
                #expect((value * factor).underlying == 0.25)
                #expect((factor * value).underlying == 0.25)
                #expect((value / factor).underlying == 3.25)
            }

            @Test func `A Y extent on a grid scales to the nearest point of the grid`() {
                let value: Space::Space.Extent.Y<Grid>.Value<Double> = 1
                let factor: Scale<1, Double> = Scale(0.3)
                #expect((value * factor).underlying == 0.25)
                #expect((factor * value).underlying == 0.25)
                #expect((value / factor).underlying == 3.25)
            }

            @Test func `A Z extent on a grid scales to the nearest point of the grid`() {
                let value: Space::Space.Extent.Z<Grid>.Value<Double> = 1
                let factor: Scale<1, Double> = Scale(0.3)
                #expect((value * factor).underlying == 0.25)
                #expect((factor * value).underlying == 0.25)
                #expect((value / factor).underlying == 3.25)
            }

            @Test func `A length on a grid scales to the nearest point of the grid`() {
                let value: Space::Space.Magnitude<Grid>.Value<Double> = 1
                let factor: Scale<1, Double> = Scale(0.3)
                #expect((value * factor).underlying == 0.25)
                #expect((factor * value).underlying == 0.25)
                #expect((value / factor).underlying == 3.25)
            }
        }
    #endif
#endif
