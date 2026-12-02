let waypoints: [Character] = ["r", "o", "y", "g", "b", "v"]
let maxDistOrder: [Character] = ["r", "v", "b", "g", "y", "o"]

struct Robot {
    var pos: Int = 0

    mutating func walkTo(_ waypoint: Character) -> Int {
        let pos = waypoints.firstIndex(of: waypoint)!
        if pos <= self.pos {
            let dist = waypoints.count - self.pos + pos
            self.pos = pos
            return dist
        }
        let dist = pos - self.pos
        self.pos = pos
        return dist
    }
}

func solveP1(_ line: String) -> Int {
    var robot = Robot()
    var ans = 0
    for w in line {
        ans += robot.walkTo(w)
    }
    return ans
}

func solveP2(_ line: String) -> Int {
    var counts: [Character:Int] = [:]
    for w in line {
        counts[w, default: 0] += 1
    }

    var ans = 0
    var robot = Robot()
    for w in maxDistOrder {
        let count = counts[w, default: 0]
        if count == 0 { continue }

        ans += robot.walkTo(w)
        ans += (count - 1) * waypoints.count
    }

    return ans
}

let line = readLine(strippingNewline: true)!
print(solveP1(line))
print(solveP2(line))
