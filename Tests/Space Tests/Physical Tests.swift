import Space
import Testing

enum `Physical Tests` {}

extension `Physical Tests` {
    @Suite struct `A measure is a quantity of length to the power of its dimensions` {
        @Test func `Lengths, areas and volumes have dimension length, length squared and length cubed`() {
            #expect(Magnitude<Space.Physical>.dimension == Quantity.Dimension(length: 1))
            #expect(Area<Space.Physical>.dimension == Quantity.Dimension(length: 2))
            #expect(Volume<Space.Physical>.dimension == Quantity.Dimension(length: 3))
        }

        @Test func `A physical length is given in metres and multiplies into an area`() {
            let side = Space.Physical.metres(2.0)
            #expect(side.underlying == 2)
            #expect(side * side == Area<Space.Physical>.amount(4.0))
            #expect(side + side == Space.Physical.metres(4.0))
            #expect(Magnitude<Space.Physical>.Value<Double>.zero + side == side)
        }
    }
}
