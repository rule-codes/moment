extension Moment {
    public enum Inertia {}
}

extension Moment.Inertia: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, mass: 1) }
}

extension Moment.Inertia {
    public typealias Value<Scalar> = Tagged<Moment.Inertia, Scalar>
}
