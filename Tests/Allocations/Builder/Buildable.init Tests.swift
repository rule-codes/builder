#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Builder
    import Testing

    extension Allocations {
        struct Sum: Buildable {
            var total = 0

            mutating func add(_ element: consuming Int) {
                total += element
            }
        }

        @Test
        func `Buildable.init(_:) allocates only the buffer its body builds`() {
            Self.record("Buildable.init(_:)", expected: 1) {
                Benchmark.consume(Sum { 1 })
            }
        }
    }
#endif
