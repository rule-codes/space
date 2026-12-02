import Space
import Testing

enum `Physical Tests` {}

extension `Physical Tests` {
    @Suite struct `A measure is a quantity of length to the power of its dimensions` {
        @Test func `Lengths, areas and volumes have dimension length, length squared and length cubed`() {
            #expect(Space::Space.Magnitude<Space.Physical>.dimension == Quantity.Dimension(length: 1))
            #expect(Space::Space.Area<Space.Physical>.dimension == Quantity.Dimension(length: 2))
            #expect(Space::Space.Volume<Space.Physical>.dimension == Quantity.Dimension(length: 3))
        }

        @Test func `A physical length is given in metres and multiplies into an area`() {
            let side = Space.Physical.metres(2.0)
            #expect(side.underlying == 2)
            #expect(side * side == Space::Space.Area<Space.Physical>.amount(4.0))
            #expect(side + side == Space.Physical.metres(4.0))
            #expect(Space::Space.Magnitude<Space.Physical>.Value<Double>.zero + side == side)
        }
    }
}
