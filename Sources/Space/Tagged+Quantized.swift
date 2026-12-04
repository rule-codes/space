#if Quantizer
    public import Quantizer
    public import Tagged

    extension Tagged::Tagged where Underlying: BinaryFloatingPoint {

        @usableFromInline
        internal static func _quantize<Q: Quantizer::Quantized>(
            _ value: Underlying,
            quantizedBy space: Q.Type
        ) -> Self {
            do {
                let grid = try Quantizer<Underlying>(quantum: Q.quantum(as: Underlying.self))
                return Self(_unchecked: try grid(value))
            } catch {
                preconditionFailure("Spatial quantization requires a valid grid and representable finite value: \(error)")
            }
        }
    }

    extension Tagged::Tagged where Tag: Space::Space.Spatial, Tag.Frame: Quantizer::Quantized, Underlying: BinaryFloatingPoint {

        @inlinable
        public var ticks: Int64 {
            do { return try ticks(as: Int64.self) } catch { preconditionFailure("Spatial ticks do not fit Int64: \(error)") }
        }

        public func ticks<T: FixedWidthInteger>(as type: T.Type) throws(Quantizer<Underlying>.Error) -> T {
            let grid = try Quantizer<Underlying>(quantum: Tag.Frame.quantum(as: Underlying.self))
            return try grid.ticks(for: underlying, as: type)
        }

        /// The value at tick `ticks` of the space's grid.
        @inlinable
        public static func ticks(_ ticks: Int64) -> Self {
            do {
                let grid = try Quantizer<Underlying>(quantum: Tag.Frame.quantum(as: Underlying.self))
                return Self(_unchecked: try grid.value(at: ticks))
            } catch {
                preconditionFailure("Spatial tick conversion requires a valid grid and finite result: \(error)")
            }
        }

        @available(*, deprecated, message: "rewrite: Tagged.ticks($0)")
        @inlinable
        public init(ticks: Int64) {
            self = .ticks(ticks)
        }
    }
#endif
