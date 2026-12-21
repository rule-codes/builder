#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Buffer_Linear
    import Builder
    import Memory
    import Memory_Small
    import Storage
    import Testing

    extension Allocations {
        @Test
        func `Builder.buildExpression(_: Buffer) returns the buffer it is given`() {
            Self.record(
                "Builder.buildExpression(_: Buffer<Storage<Memory.Allocator<Memory.Small<0>>>.Contiguous<Component>>.Linear)",
                expected: 1
            ) {
                let buffer = Builder<Int>.buildExpression(1)
                Benchmark.consume(Builder<Int>.buildExpression(buffer))
            }
        }

        @Test
        func `Builder.buildPartialBlock(first: Buffer) returns the buffer it is given`() {
            Self.record(
                "Builder.buildPartialBlock(first: Buffer<Storage<Memory.Allocator<Memory.Small<0>>>.Contiguous<Component>>.Linear)",
                expected: 1
            ) {
                let buffer = Builder<Int>.buildExpression(1)
                Benchmark.consume(Builder<Int>.buildPartialBlock(first: buffer))
            }
        }

        @Test
        func `Builder.buildPartialBlock(accumulated:next:) appends an empty buffer without allocating`() {
            Self.record("Builder.buildPartialBlock(accumulated:next:)", expected: 1) {
                let accumulated = Builder<Int>.buildExpression(1)
                let next = Builder<Int>.buildBlock()
                Benchmark.consume(
                    Builder<Int>.buildPartialBlock(accumulated: accumulated, next: next)
                )
            }
        }

        @Test
        func `Builder.buildOptional(_:) returns the buffer it is given`() {
            Self.record("Builder.buildOptional(_:)", expected: 1) {
                let buffer: Buffer<Storage<Memory.Allocator<Memory.Small<0>>>.Contiguous<Int>>.Linear? =
                    Builder<Int>.buildExpression(1)
                Benchmark.consume(Builder<Int>.buildOptional(buffer))
            }
        }

        @Test
        func `Builder.buildEither(first:) returns the buffer it is given`() {
            Self.record("Builder.buildEither(first:)", expected: 1) {
                let buffer = Builder<Int>.buildExpression(1)
                Benchmark.consume(Builder<Int>.buildEither(first: buffer))
            }
        }

        @Test
        func `Builder.buildEither(second:) returns the buffer it is given`() {
            Self.record("Builder.buildEither(second:)", expected: 1) {
                let buffer = Builder<Int>.buildExpression(1)
                Benchmark.consume(Builder<Int>.buildEither(second: buffer))
            }
        }

        @Test
        func `Builder.buildLimitedAvailability(_:) returns the buffer it is given`() {
            Self.record("Builder.buildLimitedAvailability(_:)", expected: 1) {
                let buffer = Builder<Int>.buildExpression(1)
                Benchmark.consume(Builder<Int>.buildLimitedAvailability(buffer))
            }
        }
    }
#endif
