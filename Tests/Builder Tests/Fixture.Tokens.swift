import Buffer_Linear
import Builder
import Memory
import Memory_Small
import Storage

extension Fixture {

    struct Tokens: ~Copyable {

        var storage: Buffer<Storage<Memory.Allocator<Memory.Small<0>>>.Contiguous<Fixture.Token>>.Linear

        init(
            @Builder<Fixture.Token> _ content: () ->
                Buffer<Storage<Memory.Allocator<Memory.Small<0>>>.Contiguous<Fixture.Token>>.Linear
        ) {
            self.storage = content()
        }
    }
}

extension Fixture.Tokens {

    public consuming func ids() -> [Int] {
        var out: [Int] = []
        var rest = storage
        while let element = rest.remove(from: .front) {
            out.append(element.id)
        }
        return out
    }
}
