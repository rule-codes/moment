extension Moment {
    public enum Force {}
}

extension Moment.Force: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, mass: 1, time: -2) }
}

extension Moment.Force {
    public typealias Value<Scalar> = Tagged<Moment.Force, Scalar>
}
