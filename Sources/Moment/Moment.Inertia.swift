extension Moment {
    /// The moment of inertia: how a body resists turning, stored in kilogram square metres.
    public enum Inertia {}
}

extension Moment.Inertia: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, mass: 1) }
}

extension Moment.Inertia {
    /// An amount of this kind, its scalar in kilogram square metres.
    public typealias Value<Scalar> = Tagged<Moment.Inertia, Scalar>
}
