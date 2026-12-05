import Foundation


enum Operator {
    case append(Int)
    case multiply(Int)
    case divide(Int)
    case replace(Character, Character)
    case octagonize

    public func apply(_ value: Int) -> Int {
        switch self {
        case .append(let val):
            return value * 10 + val
        case .multiply(let val):
            return value * val
        case .divide(let val):
            return value / val
        case .replace(let a, let b):
            return Int(String(value).replacingOccurrences(of: String(a), with: String(b)))!
        case .octagonize:
            return Int(String(format: "%o", value))!
        }
    }

    public static func parse(_ s: Substring) throws -> Self {
        assert(s.hasPrefix("[") && s.hasSuffix("]"))
        let s = s.dropFirst(1).dropLast(1)
        switch s.first! {
            case "o":
                return .octagonize
            case "b":
                return .divide(10)
            case "/":
                return .divide(Int(s.dropFirst(1))!)
            case "*":
                return .multiply(Int(s.dropFirst(1))!)
            default:
                if s.contains("->") {
                    return .replace(s.first!, s.last!)
                }
                return .append(Int(s)!)
        }
    }
}

class Calculator {
    let operators: [Operator]

    public init(_ operators: [Operator]) {
        self.operators = operators
    }

    public func sumOfReachableNumbers(within: Int) -> Int {
        var reached: Set<Int> = []
        self.searchReachableNumbers(within: within, value: 0, reached: &reached)
        return reached.reduce(0, +)
    }

    public func sumOfReachableNumbers() -> Int {
        var reached: Set<Int> = [0]
        self.searchReachableNumbers(value: 0, reached: &reached)
        return reached.reduce(0, +)
    }

    func searchReachableNumbers(value: Int, reached: inout Set<Int>) {
        for op in operators {
            let next = op.apply(value)
            if next >= 10_000 || reached.contains(next) {
                continue
            }
            reached.insert(next)
            self.searchReachableNumbers(value: next, reached: &reached)
        }
    }

    func searchReachableNumbers(within: Int, value: Int, reached: inout Set<Int>) {
        reached.insert(value)
        guard within > 0 else { return }

        for op in operators {
            self.searchReachableNumbers(within: within - 1, value: op.apply(value), reached: &reached)
        }
    }
}

let operators = try readLine(strippingNewline: true)!.split(separator: " ").map(Operator.parse)
let calculator = Calculator(operators)
print(calculator.sumOfReachableNumbers(within: 3))
print(calculator.sumOfReachableNumbers())
