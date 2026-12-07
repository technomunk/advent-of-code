extension Sequence where Self.Element: Numeric {
    public func sum() -> Element { return self.reduce(0, +) }
}

public func remap<K: Hashable, A: Hashable, B>(keys: [K:A], values: [K:B]) -> [A:B] {
    var result: [A:B] = [:]
    for (k, key) in keys {
        result[key] = values[k]!
    }
    return result
}
