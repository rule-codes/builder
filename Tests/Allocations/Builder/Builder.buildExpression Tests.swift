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

        @Test
        func `Builder.buildExpression(_: Component) allocates the buffer it returns`() {
            Self.record("Builder.buildExpression(_: Component)", expected: 1) {
                Benchmark.consume(Builder<Int>.buildExpression(1))
            }
        }

        @Test
        func `Builder.buildExpression(_: Component?) allocates the buffer it returns`() {
            Self.record("Builder.buildExpression(_: Component?)", expected: 1) {
                let value: Int? = 1
                Benchmark.consume(Builder<Int>.buildExpression(value))
            }
        }

        @Test
        func `Builder.buildExpression(_: S) allocates the buffer it returns`() {
            Self.record("Builder.buildExpression(_: S)", expected: 1) {
                Benchmark.consume(Builder<Int>.buildExpression([1] as [Int]))
            }
        }
    }
#endif
