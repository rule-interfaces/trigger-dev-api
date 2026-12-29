public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTimezonesResult: Hashable, Sendable, JSON.Coded {
        public var timezones: [String]?

        public init(timezones: [String]? = nil) {
            self.timezones = timezones
        }
    }
}
