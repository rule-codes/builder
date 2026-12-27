public import Buffer_Linear
public import Initialization
public import Memory
public import Memory_Small
public import Storage

public protocol Buildable: Initialization.`Protocol`, ~Copyable {

    associatedtype Element: ~Copyable

    mutating func add(_ element: consuming Element)
}

extension Buildable where Self: ~Copyable {

    @inlinable
    public init(
        @Builder<Element> _ content: () ->
            Buffer<Storage<Memory.Allocator<Memory.Small<0>>>.Contiguous<Element>>.Linear
    ) throws(Failure) {
        try self.init()
        var buffer = content()
        while let element = buffer.remove(from: .front) {
            self.add(element)
        }
    }
}
