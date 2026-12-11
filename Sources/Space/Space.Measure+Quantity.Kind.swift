public import Quantity

extension Space::Space.Measure: Quantity.Kind {
    public static var dimension: Quantity.Dimension {
        Quantity.Dimension(length: Quantity.Dimension.Exponent(integerLiteral: N))
    }
}
