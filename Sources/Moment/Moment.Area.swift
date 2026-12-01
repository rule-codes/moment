extension Moment {
    /// The second moment of area: how a cross-section resists bending, stored in metres to the fourth.
    public enum Area {}
}

extension Moment.Area: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 4) }
}

extension Moment.Area {
    /// An amount of this kind, its scalar in metres to the fourth.
    public typealias Value<Scalar> = Tagged<Moment.Area, Scalar>
}
