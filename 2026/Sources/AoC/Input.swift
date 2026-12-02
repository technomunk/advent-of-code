public struct LineReadingIter: Sequence, IteratorProtocol {
    public func next() -> String? {
        readLine(strippingNewline: true)
    }
}

public func lines() -> LineReadingIter {
    LineReadingIter()
}
