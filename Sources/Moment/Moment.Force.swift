extension Moment {
    /// The moment of force, torque: how hard something turns, stored in newton metres.
    public enum Force {}
}

extension Moment.Force: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, mass: 1, time: -2) }
}

extension Moment.Force {
    /// An amount of this kind, its scalar in newton metres.
    public typealias Value<Scalar> = Tagged<Moment.Force, Scalar>
}
