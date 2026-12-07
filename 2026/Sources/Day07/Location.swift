import RegexBuilder

nonisolated(unsafe) let name = Capture { OneOrMore(.word) } transform: { String($0) }
nonisolated(unsafe) let int = TryCapture {
    Optionally { One(.anyOf("+-")) }
    OneOrMore(.digit)
} transform: { Int($0) }

nonisolated(unsafe) let reAt = Regex { "is at "; int; ","; int }
nonisolated(unsafe) let reFrom = Regex { "is "; int; ","; int; " from "; name }
nonisolated(unsafe) let reBetween = Regex { "is between "; name; " and "; name }

public enum Location {
    case at(Int, Int)
    case from(String, Int, Int)
    case between(String, String)

    public static func parse(_ s: Substring) -> Self? {
        if let m = s.wholeMatch(of: reAt) { return .at(m.1, m.2) }
        if let m = s.wholeMatch(of: reFrom) { return .from(m.3, m.1, m.2) }
        if let m = s.wholeMatch(of: reBetween) { return .between(m.1, m.2) }
        return nil
    }
}
