import AoC

struct RotatedSquares: Sequence, IteratorProtocol {
    let x: Int
    let y: Int
    var dx: Int
    var dy: Int

    public init(x: Int, y: Int, sz: Int) {
        self.x = x
        self.y = y
        self.dx = sz
        self.dy = 0
    }

    public mutating func next() -> [(Int, Int)]? {
        guard self.dx > 1 else { return nil }
        self.dx -= 1
        self.dy += 1
        let sq = [(x, y), (x+dx, y+dy), (x+dx-dy, y+dy+dx), (x-dy, y+dx)]
        return sq
    }
}

class TreeGrid: Grid<Bool> {
    init<S: Sequence>(rows: S) throws(GridError) where S.Element == String {
        try super.init(rows: rows.map { $0.map { $0 == "#" } } )
    }

    func countSquares(rotated: Bool) -> Int {
        var count = 0
        for x in 0..<(self.width - 1) {
            for y in 0..<(self.height - 1) {
                count += self.countSquaresWithTopLeftAt(x, y)
                if rotated {
                    count += self.countRotatedSquaresWithTopAt(x, y)
                }
            }
        }
        return count
    }

    func countSquaresWithTopLeftAt(_ x: Int, _ y: Int) -> Int {
        let sz = min(self.width - x, self.height - y)
        guard sz > 1 else { return 0 }
        return (1..<sz).count(where: { self.hasSquareWithTopLeftAt(x: x, y: y, sz: $0) })
    }

    func countRotatedSquaresWithTopAt(_ x: Int, _ y: Int) -> Int {
        var count = 0
        for sz in 2 ..< self.width {
            count += RotatedSquares(x: x, y: y, sz: sz)
                .count(where: { $0.allSatisfy({ (x, y) in return self.isTree(x, y) }) })
        }
        return count
    }

    func hasSquareWithTopLeftAt(x: Int, y: Int, sz: Int) -> Bool {
        guard x + sz < self.width, y + sz < self.height else {
            return false
        }
        return [(x, y), (x+sz, y), (x, y+sz), (x+sz, y+sz)]
            .allSatisfy({ (x, y) in return self.isTree(x, y) })
    }

    func isTree(_ x: Int, _ y: Int) -> Bool {
        return self[x, y, default: false]
    }
}

let grid = try TreeGrid(rows: lines())
print(grid.countSquares(rotated: false))
print(grid.countSquares(rotated: true))
