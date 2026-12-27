import Moment
import Testing

enum `Moment Tests` {}

extension `Moment Tests` {
    @Suite struct `Moment holds kinds of quantity` {
        @Test func `Area is in metres to the fourth, of dimension length: 4`() {
            #expect(Moment.Area.dimension == Quantity.Dimension(length: 4))
            #expect(Moment.Area.amount(2.5).underlying == 2.5)
        }

        @Test func `Inertia is in kilogram square metres, of dimension length: 2, mass: 1`() {
            #expect(Moment.Inertia.dimension == Quantity.Dimension(length: 2, mass: 1))
            #expect(Moment.Inertia.amount(2.5).underlying == 2.5)
        }

        @Test func `Force is in newton metres, of dimension length: 2, mass: 1, time: -2`() {
            #expect(Moment.Force.dimension == Quantity.Dimension(length: 2, mass: 1, time: -2))
            #expect(Moment.Force.amount(2.5).underlying == 2.5)
        }
    }

    @Suite struct `Each moment is a product of its parts` {
        @Test func `Their dimensions balance`() throws {
            #expect(try Moment.Area.dimension == Space::Space.Area<Space.Physical>.dimension * Space::Space.Area<Space.Physical>.dimension)
            #expect(try Moment.Inertia.dimension == Mass.dimension * Space::Space.Area<Space.Physical>.dimension)
            #expect(try Moment.Force.dimension == Force.dimension * Space::Space.Measure<1, Space.Physical>.dimension)
        }

        @Test func `The products`() {
            #expect(Space::Space.Area<Space.Physical>.amount(2.0) * Space::Space.Area<Space.Physical>.amount(3.0) == Moment.Area.amount(6.0))
            #expect(Mass.kilograms(2.0) * Space::Space.Area<Space.Physical>.amount(3.0) == Moment.Inertia.amount(6.0))
            #expect(Force.newtons(2.0) * Space.Physical.metres(3.0) == Moment.Force.amount(6.0))
        }
    }
}
