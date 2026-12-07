public struct Queue<Element>: Sequence, IteratorProtocol {
    var backing: [Element] = []
    var head: Int = 0

    public init() {}

    public init<S: Sequence>(_ s: S) where S.Element == Element {
        backing = Array(s)
    }

    public mutating func append(_ e: Element) {
        backing.append(e)
    }

    public mutating func extend<S: Sequence>(_ s: S) where S.Element == Element {
        backing.append(contentsOf: s)
    }

    public mutating func take() -> Element? {
        if head >= backing.count {
            return nil
        }
        let result = backing[head]
        head += 1
        return result
    }

    public mutating func next() -> Element? {
        return self.take()
    }

    public var count: Int { return backing.count - head }

    public var isEmpty: Bool { return backing.count == head }
}
