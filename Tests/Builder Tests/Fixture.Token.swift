import Builder

extension Fixture {

    struct Token: ~Copyable {

        var id: Int

        init(_ id: Int) {
            self.id = id
        }
    }
}
