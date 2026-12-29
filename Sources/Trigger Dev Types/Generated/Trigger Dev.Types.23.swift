public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvVarValue: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var availability: `Trigger Dev`.EnvVarAvailability?

        public init(value: String, availability: `Trigger Dev`.EnvVarAvailability? = nil) {
            self.value = value
            self.availability = availability
        }
    }
}
