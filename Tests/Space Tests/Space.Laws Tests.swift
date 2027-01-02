import Space
import Space_Test_Support
import Tagged
import Testing

private enum Plane {}

#if Quantizer
    private enum Grid: Quantizable {
        typealias Scalar = Double
        static var quantum: Double { 0.01 }
    }
#endif

@Suite
struct `Space.Laws Tests` {

    @Test(arguments: [-2.5, 0, 0.125, 7])
    func `Negating a spatial value twice gives it back, and zero is zero`(value: Double) {
        let point = Space::Space.Coordinate.X<Plane>.Value<Double>(_unchecked: value)
        #expect(Space::Space.Laws.negation(point))
    }

    @Test(arguments: [-1.2345, 0, 0.005, 1.235, 1000.4999])
    func `Quantizing a quantized value changes nothing`(value: Double) {
        #expect(Space::Space.Laws.quantization(Space::Space.Coordinate.X<Plane>.self, value))
        #if Quantizer
            #expect(Space::Space.Laws.quantization(Space::Space.Coordinate.X<Grid>.self, value))
        #endif
    }
}
