public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvVarValue: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var availability: TriggerDev.EnvVarAvailability?

        public init(value: String, availability: TriggerDev.EnvVarAvailability? = nil) {
            self.value = value
            self.availability = availability
        }
    }
}
