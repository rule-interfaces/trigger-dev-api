public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvVar: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var availability: `Trigger Dev`.EnvVarAvailability?

        public init(name: String, value: String, availability: `Trigger Dev`.EnvVarAvailability? = nil) {
            self.name = name
            self.value = value
            self.availability = availability
        }
    }
}
