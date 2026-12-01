# moment

Use this package when a value is one of the kinds of moment. `Moment` is a namespace; each kind nested in it is a kind of quantity of swift-quantity, and an amount of it is a `Tagged<Moment.Kind, Scalar>`. An area times an area is a second moment of area, a mass times an area a moment of inertia, and a force times a length a torque. Torque is not energy, though they share a dimension; energy owns no `force * length`.

## Laws

- `Moment.Area` is the second moment of area: how a cross-section resists bending, stored in metres to the fourth, of dimension length: 4; make an amount with `Moment.Area.amount(_:)`.
- `Moment.Inertia` is the moment of inertia: how a body resists turning, stored in kilogram square metres, of dimension length: 2, mass: 1; make an amount with `Moment.Inertia.amount(_:)`.
- `Moment.Force` is the moment of force, torque: how hard something turns, stored in newton metres, of dimension length: 2, mass: 1, time: -2; make an amount with `Moment.Force.amount(_:)`.
- Amounts of one kind add, scale and compare as swift-quantity gives every kind; they never mix with another kind, even one of the same dimension.
- An area times an area is a second moment of area.
- A mass times an area is a moment of inertia.
- A force times a length is a torque.
