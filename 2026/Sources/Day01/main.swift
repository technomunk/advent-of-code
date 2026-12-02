import AoC

func solve(_ input: [Int]) -> (Int, Int) {
    var counts: [Int:Int] = [:]
    for i in input {
        counts[i, default: 0] += 1
    }

    let cts = counts.values.sorted()
    let minCounts = cts.prefix(3)
    let maxCounts = cts.suffix(3)

    var minAns = 1
    var maxAns = 1
    for (v, c) in counts {
        if minCounts.contains(c) {
            minAns *= v
        }
        if maxCounts.contains(c) {
            maxAns *= v
        }
    }
    return (maxAns, minAns)
}


let values = lines().compactMap { Int($0) }
let (p1, p2) = solve(values)
print(p1)
print(p2)
