import AoC

extension Bool {
    var int: Int {
        return self ? 1 : 0
    }
}

struct Square {
    let x: Int
    let y: Int
    var a: Int
    var b: Int

    public init(x: Int, y: Int, size: Int, rotation: Int = 0) {
        self.x = x
        self.y = y
        self.a = size - rotation
        self.b = rotation
    }

    public mutating func rotate() -> Bool {
        guard self.a > 1 else { return false }
        self.a -= 1
        self.b += 1
        return true
    }

    public var xBounds: (Int, Int) {
        return (x - b, x + a)
    }

    public var yBounds: (Int, Int) {
        return (y, y + a - b)
    }

    public var vertices: SquareVertices {
        return SquareVertices(self)
    }

    public subscript(_ idx: Int) -> (Int, Int) {
        assert(idx >= 0 && idx <= 3, "A square has only 4 sides")
        switch idx {
        case 0:
            return (x, y)
        case 1:
            return (x+a, y+b)
        case 2:
            return (x+a-b, y+b+a)
        case 3:
            return (x-b, y+a)
        default:
            return (-1, -1)
        }
    }
}

struct SquareVertices: Sequence, IteratorProtocol {
    let square: Square
    var step: Int = -1

    init(_ square: Square) {
        self.square = square
    }

    mutating func next() -> (Int, Int)? {
        guard step < 3 else { return nil }
        self.step += 1
        return square[self.step]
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
                count += self.countSquaresFrom(x: x, y: y, rotated: rotated)
            }
        }
        return count
    }

    func countSquaresFrom(x: Int, y: Int, rotated: Bool) -> Int {
        guard self.hasTree(x, y) else { return 0 }

        let maxSz = rotated ? self.width : min(self.width - x, self.height - y)
        guard maxSz > 1 else { return 0 }

        var count = 0
        for sz in 1..<maxSz {
            var sq = Square(x: x, y: y, size: sz)
            count += self.hasSquare(sq).int
            if rotated && sz > 1 {
                while sq.rotate() {
                    count += self.hasSquare(sq).int
                }
            }
        }
        return count
    }

    func hasSquare(_ sq: Square) -> Bool {
        let (minX, maxX) = sq.xBounds
        guard minX >= 0, maxX < self.width else { return false }
        let (minY, maxY) = sq.yBounds
        guard minY >= 0, maxY < self.height else { return false }
        return sq.vertices.allSatisfy({ (x, y) in return self.hasTree(x, y) })
    }

    func hasTree(_ x: Int, _ y: Int) -> Bool {
        return self[x, y, default: false]
    }
}

let grid = try TreeGrid(rows: lines())
print(grid.countSquares(rotated: false))
print(grid.countSquares(rotated: true))
