public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvVar: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var availability: TriggerDev.EnvVarAvailability?

        public init(name: String, value: String, availability: TriggerDev.EnvVarAvailability? = nil) {
            self.name = name
            self.value = value
            self.availability = availability
        }
    }
}
