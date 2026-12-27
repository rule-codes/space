public import Tagged

#if Quantizer
    #if !hasFeature(Embedded)
        import Quantizer
    #endif
#endif

extension Tagged::Tagged where Underlying: BinaryFloatingPoint {

    @usableFromInline
    internal static func _quantize<S>(_ value: Underlying, in space: S.Type) -> Self {
        #if Quantizer && !hasFeature(Embedded)
            if let quantized = S.self as? any Quantizable.Type { return _quantize(value, quantizedBy: quantized) }
        #endif
        return Self(_unchecked: value)
    }
}

#if Quantizer
    #if !hasFeature(Embedded)
        extension Tagged::Tagged where Underlying: BinaryFloatingPoint {

            @usableFromInline
            internal static func _quantize<Q: Quantizable>(
                _ value: Underlying,
                quantizedBy space: Q.Type
            ) -> Self {
                let quantum = Q.quantum(as: Underlying.self)
                do throws(Quantizer<Underlying>.Error) {
                    return Self(_unchecked: try Quantizer<Underlying>(quantum: quantum)(value))
                } catch {
                    guard error == .outOfRange, (value / quantum).isFinite else { return Self(_unchecked: value) }
                    return Self(_unchecked: Underlying(signOf: value, magnitudeOf: .infinity))
                }
            }
        }
    #endif
#endif
