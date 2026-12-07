import AoC

class LocationSet {
    var locations: [String:Location]

    public init<S: Sequence>(_ ls: S) where S.Element == String {
        var result: [String:Location] = [:]
        for l in ls {
            let parts = l.split(separator: " ", maxSplits: 1)
            let name = String(parts[0])
            let location = Location.parse(parts[1])!
            result[name] = location
        }
        locations = result
    }

    public func eval(_ l: String) -> (Int, Int) {
        switch locations[l]! {
        case .at(let x, let y):
            return (x, y)
        case .from(let b, let dx, let dy):
            let (x, y) = eval(b)
            let rx = x + dx
            let ry = y + dy
            locations[l] = Location.at(rx, ry)
            return (rx, ry)
        case .between(let a, let b):
            let (ax, ay) = eval(a)
            let (bx, by) = eval(b)
            let rx = (ax + bx) / 2
            let ry = (ay + by) / 2
            locations[l] = Location.at(rx, ry)
            return (rx, ry)
        }
    }
}

let instructions = LocationSet(lines())
print(instructions.eval("SHOVEL"))
// print(instructions.eval("X"))
