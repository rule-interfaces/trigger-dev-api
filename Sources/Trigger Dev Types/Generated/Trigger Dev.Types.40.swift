import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionTriggerConfig: Hashable, Sendable, JSON.Coded {
        @Named("basePayload")
        public var basePayload: JSON
        public var machine: String?
        public var queue: String?
        public var tags: [String]?
        @Named("maxAttempts")
        public var maxAttempts: Int64?
        @Named("maxDuration")
        public var maxDuration: Int64?
        @Named("lockToVersion")
        public var lockToVersion: String?
        public var region: String?
        @Named("idleTimeoutInSeconds")
        public var idleTimeoutInSeconds: Int64?

        public init(
            basePayload: JSON,
            machine: String? = nil,
            queue: String? = nil,
            tags: [String]? = nil,
            maxAttempts: Int64? = nil,
            maxDuration: Int64? = nil,
            lockToVersion: String? = nil,
            region: String? = nil,
            idleTimeoutInSeconds: Int64? = nil
        ) {
            self.basePayload = basePayload
            self.machine = machine
            self.queue = queue
            self.tags = tags
            self.maxAttempts = maxAttempts
            self.maxDuration = maxDuration
            self.lockToVersion = lockToVersion
            self.region = region
            self.idleTimeoutInSeconds = idleTimeoutInSeconds
        }
    }
}
