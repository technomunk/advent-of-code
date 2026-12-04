extension Sequence where Self.Element: Numeric {
    public func sum() -> Element { return self.reduce(0, +) }
}
