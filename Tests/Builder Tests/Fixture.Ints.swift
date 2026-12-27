import Buffer_Linear
import Builder
import Memory
import Memory_Small
import Storage

extension Fixture {

    struct Ints: ~Copyable {

        var storage: Buffer<Storage<Memory.Allocator<Memory.Small<0>>>.Contiguous<Int>>.Linear

        init(
            @Builder<Int> _ content: () ->
                Buffer<Storage<Memory.Allocator<Memory.Small<0>>>.Contiguous<Int>>.Linear
        ) {
            self.storage = content()
        }
    }
}

extension Fixture.Ints {

    public consuming func values() -> [Int] {
        var out: [Int] = []
        var rest = storage
        while let element = rest.remove(from: .front) {
            out.append(element)
        }
        return out
    }
}
