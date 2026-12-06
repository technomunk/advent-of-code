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
        var q: [(Int, Int)] = []
        for corner in corners() {
            dists[corner] = 0
            q.append((corner, 0))
        }

        var head = 0
        while head < q.count {
            let (n, d) = q[head]
            head += 1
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
