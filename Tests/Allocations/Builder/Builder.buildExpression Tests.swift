#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Builder
    import Testing

    extension Allocations {
        @Test
        func `Builder.buildExpression(_:) allocates the buffer it returns`() {
            Self.record("Builder.buildExpression(_:)", expected: 1) {
                Benchmark.consume(Builder<Int>.buildExpression(1))
            }
        }
    }
#endif
