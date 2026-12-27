public import Tagged

#if Quantizer
    public import Quantizer
#endif

extension Tagged::Tagged where Tag: Space::Space.Spatial, Underlying: AdditiveArithmetic {

    @_disfavoredOverload
    @inlinable
    public static var zero: Self {
        Self(_unchecked: .zero)
    }
}

extension Tagged::Tagged where Tag: Space::Space.Spatial, Underlying: SignedNumeric {

    @_disfavoredOverload
    @inlinable
    public static prefix func - (value: Self) -> Self {
        Self(_unchecked: -value.underlying)
    }
}

extension Tagged::Tagged where Tag: Space::Space.Spatial, Underlying: BinaryFloatingPoint {

    @inlinable
    public static func quantized(_ value: Underlying) -> Self {
        ._quantize(value, in: Tag.Frame.self)
    }
}

#if Quantizer
    extension Tagged::Tagged where Tag: Space::Space.Spatial, Tag.Frame: Quantizable, Underlying: BinaryFloatingPoint {

        @inlinable
        public var ticks: Int64 {
            get throws(Quantizer<Underlying>.Error) { try ticks(as: Int64.self) }
        }

        public func ticks<T: FixedWidthInteger>(as type: T.Type) throws(Quantizer<Underlying>.Error) -> T {
            let grid = try Quantizer<Underlying>(quantum: Tag.Frame.quantum(as: Underlying.self))
            return try grid.ticks(for: underlying, as: type)
        }

        @inlinable
        public static func ticks(_ ticks: Int64) throws(Quantizer<Underlying>.Error) -> Self {
            let grid = try Quantizer<Underlying>(quantum: Tag.Frame.quantum(as: Underlying.self))
            return Self(_unchecked: try grid.value(at: ticks))
        }
    }
#endif
