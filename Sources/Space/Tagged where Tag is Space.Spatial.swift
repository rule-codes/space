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
        value.map { -$0 }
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
            do throws(Quantizer<Underlying>.Error) { return try ticks(as: Int64.self) } catch { preconditionFailure("Spatial ticks do not fit Int64: \(error)") }
        }

        public func ticks<T: FixedWidthInteger>(as type: T.Type) throws(Quantizer<Underlying>.Error) -> T {
            let grid = try Quantizer<Underlying>(quantum: Tag.Frame.quantum(as: Underlying.self))
            return try grid.ticks(for: underlying, as: type)
        }

        @inlinable
        public static func ticks(_ ticks: Int64) -> Self {
            do throws(Quantizer<Underlying>.Error) {
                let grid = try Quantizer<Underlying>(quantum: Tag.Frame.quantum(as: Underlying.self))
                return Self(_unchecked: try grid.value(at: ticks))
            } catch {
                preconditionFailure("Spatial tick conversion requires a valid grid and finite result: \(error)")
            }
        }
    }
#endif
