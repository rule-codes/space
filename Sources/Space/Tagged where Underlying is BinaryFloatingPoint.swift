public import Tagged

#if Quantizer
    #if !hasFeature(Embedded)
        import Quantizer
    #endif
#endif

extension Tagged::Tagged where Underlying: BinaryFloatingPoint {

    @usableFromInline
    internal static func _quantize<S>(_ value: Underlying, in space: S.Type) -> Self {
        #if Quantizer
            #if !hasFeature(Embedded)
                guard let quantized = S.self as? any Quantizable.Type else {
                    return Self(_unchecked: value)
                }
                return _quantize(value, quantizedBy: quantized)
            #else
                Self(_unchecked: value)
            #endif
        #else
            Self(_unchecked: value)
        #endif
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
                do throws(Quantizer<Underlying>.Error) {
                    let grid = try Quantizer<Underlying>(quantum: Q.quantum(as: Underlying.self))
                    return Self(_unchecked: try grid(value))
                } catch {
                    preconditionFailure("Spatial quantization requires a valid grid and representable finite value: \(error)")
                }
            }
        }
    #endif
#endif
