public import Quantity

extension Tagged::Tagged where Tag == Space::Space.Area<Space.Physical>, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Space::Space.Area<Space.Physical>.Value<Underlying>) -> Moment.Area.Value<Underlying> {
        Moment.Area.amount(lhs.underlying * rhs.underlying)
    }
}
