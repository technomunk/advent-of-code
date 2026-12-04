import AoC

struct Pattern {
    var data: [Character]
    let length: Int

    public init(length: Int) {
        self.length = length
        data = Array()
    }

    public mutating func canProduce(_ line: String) -> Bool {
        data.removeAll(keepingCapacity: true)
        for (i, lc) in line.enumerated() {
            guard self.matches(at: i, character: lc) else { return false }
        }
        return true
    }

    mutating func matches(at: Int, character: Character) -> Bool {
        let at = at % self.length
        if at >= self.data.count {
            assert(at == self.data.count)
            self.data.append(character)
            return true
        }

        if self.data[at] == character || character == "?" { return true }

        if self.data[at] == "?" {
            self.data[at] = character
            return true
        }
        return false
    }
}

func minPatternLength(_ line: String) -> Int {
    if line.allSatisfy({ $0 == "?" }) { return 1 }
    for sz in 1..<line.count {
        var p = Pattern(length: sz)
        if p.canProduce(line) {
            return sz
        }
    }
    return line.count
}

let input = Array(lines())
print(input.map(minPatternLength).sum())
print(minPatternLength(input.joined()))
