import Builder

extension Fixture {

    struct Unique {

        var elements: [Int]

        init() {
            self.elements = []
        }
    }
}

extension Fixture.Unique: Buildable {

    mutating func add(_ element: consuming Int) {
        if !elements.contains(element) {
            elements.append(element)
        }
    }
}
