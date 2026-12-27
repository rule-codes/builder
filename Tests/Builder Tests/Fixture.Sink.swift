import Buffer_Linear
import Builder
import Memory
import Memory_Small
import Storage

extension Fixture {

    struct Sink: ~Copyable {

        var storage: Buffer<Storage<Memory.Allocator<Memory.Small<0>>>.Contiguous<Fixture.Token>>.Linear

        init() {
            self.storage = Buffer<
                Storage<Memory.Allocator<Memory.Small<0>>>.Contiguous<Fixture.Token>
            >.Linear(minimumCapacity: .zero)
        }
    }
}

extension Fixture.Sink: Buildable {

    mutating func add(_ element: consuming Fixture.Token) {
        storage.append(consume element)
    }
}

extension Fixture.Sink {

    public consuming func ids() -> [Int] {
        var out: [Int] = []
        var rest = storage
        while let element = rest.remove(from: .front) {
            out.append(element.id)
        }
        return out
    }
}
