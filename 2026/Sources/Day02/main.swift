let waypoints: [Character] = ["r", "o", "y", "g", "b", "v"]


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

var robot = Robot()
var p1 = 0
while let line = readLine(strippingNewline: true) {
    for w in line {
        p1 += robot.walkTo(w)
    }
}
print(p1)
