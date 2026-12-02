public import Quantity

extension Tagged::Tagged where Tag == Mass, Underlying: Numeric {
    /// The moment of inertia: this mass times the area `rhs`.
    @inlinable
    public static func * (lhs: Self, rhs: Space::Space.Area<Space.Physical>.Value<Underlying>) -> Moment.Inertia.Value<Underlying> {
        Moment.Inertia.amount(lhs.underlying * rhs.underlying)
    }
}
