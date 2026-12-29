public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvVarAvailability: Hashable, Sendable, JSON.Coded {
        public var runs: Bool
        public var builds: Bool

        public init(runs: Bool, builds: Bool) {
            self.runs = runs
            self.builds = builds
        }
    }
}
