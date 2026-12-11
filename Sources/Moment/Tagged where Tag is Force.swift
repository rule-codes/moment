public import Quantity

extension Tagged::Tagged where Tag == Force, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Space::Space.Measure<1, Space.Physical>.Value<Underlying>) -> Moment.Force.Value<Underlying> {
        Moment.Force.amount(lhs.underlying * rhs.underlying)
    }
}
