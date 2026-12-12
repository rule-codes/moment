#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Moment
    import Testing

    extension Allocations {
        @Test
        func `Tagged.*(_:_:)`() {
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) {
                Benchmark.consume(Space::Space.Area<Space.Physical>.amount(2.0) * Space::Space.Area<Space.Physical>.amount(3.0))
            }
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) {
                Benchmark.consume(Mass.kilograms(2.0) * Space::Space.Area<Space.Physical>.amount(3.0))
            }
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) {
                Benchmark.consume(Force.newtons(2.0) * Space.Physical.metres(3.0))
            }
        }
    }
#endif
