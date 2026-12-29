import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkewProtectionThresholdState: Hashable, Sendable, JSON.Coded {
        @Named("currentVersion")
        public var currentVersion: String?
        public var threshold: `Trigger Dev`.SkewProtectionThreshold?
        public var tasks: [String: `Trigger Dev`.SkewProtectionThreshold]?

        public init(currentVersion: String? = nil, threshold: `Trigger Dev`.SkewProtectionThreshold? = nil, tasks: [String: `Trigger Dev`.SkewProtectionThreshold]? = nil) {
            self.currentVersion = currentVersion
            self.threshold = threshold
            self.tasks = tasks
        }
    }
}
