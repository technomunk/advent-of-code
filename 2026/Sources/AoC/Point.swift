public struct Pt2: Hashable {
    public var x: Int
    public var y: Int

    public init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }
}

public func taxiDist(_ a: Pt2, _ b: Pt2) -> Int {
    return abs(a.x - b.x) + abs(a.y - b.y)
}
