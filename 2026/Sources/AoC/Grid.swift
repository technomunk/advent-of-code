public enum GridError: Error {
    case invalidSize
    case notRectangular
}

open class Grid<Element> {
    var values: [Element]
    public private(set) var width: Int
    public private(set) var height: Int

    public init<S: Sequence>(
        _ values: S,
        width: Int,
        height: Int? = nil
    )
        throws(GridError)
        where S.Element == Element
    {
        guard width > 0 else { throw .invalidSize }
        let values = Array(values)
        let height = height ?? values.count / width
        guard values.count == width * height else { throw .notRectangular }
        self.width = width
        self.height = height
        self.values = values
    }

    public init<Rows: Sequence>(rows: Rows) throws(GridError)
    where Rows.Element: Sequence, Rows.Element.Element == Element
    {
        var values: [Element] = []
        var width: Int = 0
        var height: Int = 0
        for row in rows {
            if values.count == 0 {
                values.append(contentsOf: row)
                width = values.count
            } else {
                let oldCount = values.count
                values.append(contentsOf: row)
                if values.count - oldCount != width { throw .notRectangular }
            }
            height += 1
        }
        guard height > 0 else { throw .invalidSize }
        self.width = width
        self.height = height
        self.values = values
    }

    public var count: Int { get { self.values.count } }

    public subscript(_ x: Int, _ y: Int, default defaultVal: Element) -> Element {
        guard x >= 0, x < self.width, y >= 0, y < self.height else {
            return defaultVal
        }
        return self.values[y * self.width + x]
    }

    public subscript(_ x: Int, _ y: Int) -> Element {
        get {
            assert(x >= 0 && x < self.width)
            assert(y >= 0 && y < self.height)
            return self.values[y * self.width + x]
        }
        set(val) {
            assert(x >= 0 && x < self.width)
            assert(y >= 0 && y < self.height)
            self.values[y * self.width + x] = val
        }
    }
}
