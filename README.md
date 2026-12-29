# moment

Use this package when a value is one of the kinds of moment.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/moment", branch: "main")`
- `.product(name: "Moment", package: "moment")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Moment` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Moment

- `Moment` (enum)
- `Moment.Area` (enum)
- `Moment.Area.Value` (typealias)
- `Moment.Force` (enum)
- `Moment.Force.Value` (typealias)
- `Moment.Inertia` (enum)
- `Moment.Inertia.Value` (typealias)
