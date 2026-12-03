import AoC

class TreeGrid: Grid<Bool> {
    init<S: Sequence>(rows: S) throws(GridError) where S.Element == String {
        try super.init(rows: rows.map { $0.map { $0 == "#" } } )
    }

    func countSquares() -> Int {
        var count = 0
        for x in 0..<(self.width - 1) {
            for y in 0..<(self.height - 1) {
                count += self.countSquaresWithTopLeftAt(x, y)
            }
        }
        return count
    }

    func countRotatedSquares() -> Int {

    }

    func countSquaresWithTopLeftAt(_ x: Int, _ y: Int) -> Int {
        let sz = min(self.width - x, self.height - y)
        guard sz > 1 else { return 0 }
        return (1..<sz).count(where: { self.hasSquareWithTopLeftAt(x: x, y: y, sz: $0) })
    }

    func hasSquareWithTopLeftAt(x: Int, y: Int, sz: Int) -> Bool {
        guard x + sz < self.width, y + sz < self.height else {
            return false
        }
        return [(x, y), (x+sz, y), (x, y+sz), (x+sz, y+sz)]
            .allSatisfy({ (x, y) in return self[x, y] })
    }
}

let grid = try TreeGrid(rows: lines())
print(grid.countSquares())
