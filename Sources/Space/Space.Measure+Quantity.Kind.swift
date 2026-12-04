public import Quantity

extension Space::Space.Measure: Quantity.Kind {
    /// A measure of an extent of `N` dimensions is a length to the power `N`, in its space's unit.
    public static var dimension: Quantity.Dimension {
        Quantity.Dimension(length: Quantity.Dimension.Exponent(integerLiteral: N))
    }
}
