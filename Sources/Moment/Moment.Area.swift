extension Moment {
    public enum Area {}
}

extension Moment.Area: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 4) }
}

extension Moment.Area {
    public typealias Value<Scalar> = Tagged<Moment.Area, Scalar>
}
