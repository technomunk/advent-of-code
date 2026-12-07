import AoC

class Graph {
    var links: [Int:[Int]] = [:]

    public func link(_ a: Int, _ b: Int) {
        var al = links[a, default: []]
        al.append(b)
        links[a] = al

        var bl = links[b, default: []]
        bl.append(a)
        links[b] = bl
    }

    public func middleNode() -> Int {
        var dists: [Int:Int] = [:]
        var q: Queue<(Int, Int)> = Queue()
        for corner in corners() {
            dists[corner] = 0
            q.append((corner, 0))
        }

        while let (n, d) = q.take() {
            for neighbor in links[n]! {
                if dists[neighbor, default: Int.max] <= d + 1 {
                    continue
                }
                dists[neighbor] = d + 1
                q.append((neighbor, d + 1))
            }
        }

        return dists.max(by: { a, b in a.value < b.value })!.key
    }

    public func dist(_ a: Int, to: [Int]) -> [Int:Int] {
        var dists: [Int:Int] = [a:0]
        var q = Queue([(a, 0)])

        while let (n, d) = q.take() {
            for neighbor in links[n]! {
                if dists[neighbor, default: Int.max] <= d + 1 {
                    continue
                }
                dists[neighbor] = d + 1
                q.append((neighbor, d+1))
            }
        }

        return dists.filter({ to.contains($0.key) })
    }

    public func findCoord(of: Int, given: [Int:Pt2]) -> Pt2 {
        let steps = self.dist(of, to: Array(given.keys))
        var dists: [Pt2:Int] = [:]
        for (k, pt) in given {
            dists[pt] = steps[k]!
        }

        for x in 1...50 {
            for y in 1...50 {
                let coord = Pt2(x: x, y: y)
                if dists.allSatisfy({ taxiDist($0.key, coord) == $0.value }) {
                    return coord
                }
            }
        }
        return Pt2(x: -1, y: -1)
    }

    public var description: String { return links.description }

    public var count: Int { return links.count }

    func corners() -> [Int] {
        return links
            .filter({ $0.value.count == 2 })
            .map({ $0.key })
    }
}

func parseGraph<S: Sequence>(_ s: S) -> Graph where S.Element == String {
    let graph = Graph()
    for l in s {
        let parts = l.split(separator: "-")
        let a = parts[0]
        for b in parts[1].split(separator: ",") {
            graph.link(Int(a)!, Int(b)!)
        }
    }
    return graph
}

let graph = parseGraph(lines())
print(graph.middleNode())
let coord = graph.findCoord(of: 2026, given: [1: Pt2(x: 47, y: 30), 2: Pt2(x: 29,y: 59), 3: Pt2(x: 56, y: 35)])
print("\(coord.x),\(coord.y)")
