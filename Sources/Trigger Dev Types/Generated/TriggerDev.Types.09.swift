import Coder_Macros
public import JSON
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkewProtectionThresholdState: Hashable, Sendable, JSON.Coded {
        @Named("currentVersion")
        public var currentVersion: String?
        public var threshold: TriggerDev.SkewProtectionThreshold?
        public var tasks: [String: TriggerDev.SkewProtectionThreshold]?

        public init(currentVersion: String? = nil, threshold: TriggerDev.SkewProtectionThreshold? = nil, tasks: [String: TriggerDev.SkewProtectionThreshold]? = nil) {
            self.currentVersion = currentVersion
            self.threshold = threshold
            self.tasks = tasks
        }
    }
}
