public import Builder
public import Initialization_Test_Support

extension Builder where Component: ~Copyable {

    public enum Laws {}
}

extension Builder.Laws {

    @inlinable
    public static func determinism<T: Buildable & ~Copyable, O: Equatable>(
        _ type: T.Type,
        adding elements: [Component],
        observe: (borrowing T) -> O
    ) throws(T.Failure) -> Bool where T.Element == Component {
        var first = try T()
        var second = try T()
        for element in elements {
            first.add(element)
            second.add(element)
        }
        return observe(first) == observe(second)
    }
}
