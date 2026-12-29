public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedSessionResponseBody: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        @Named("taskIdentifier")
        public var taskIdentifier: String
        public var tags: [String]
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("runId")
        public var runId: String
        @Named("publicAccessToken")
        public var publicAccessToken: String
        @Named("isCached")
        public var isCached: Bool
        @Named("externalId")
        public var externalId: String?
        @Named("triggerConfig")
        public var triggerConfig: `Trigger Dev`.SessionTriggerConfig?
        @Named("currentRunId")
        public var currentRunId: String?
        public var metadata: JSON?
        @Named("closedAt")
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("closedReason")
        public var closedReason: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            type: String,
            taskIdentifier: String,
            tags: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            runId: String,
            publicAccessToken: String,
            isCached: Bool,
            externalId: String? = nil,
            triggerConfig: `Trigger Dev`.SessionTriggerConfig? = nil,
            currentRunId: String? = nil,
            metadata: JSON? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            closedReason: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.type = type
            self.taskIdentifier = taskIdentifier
            self.tags = tags
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.runId = runId
            self.publicAccessToken = publicAccessToken
            self.isCached = isCached
            self.externalId = externalId
            self.triggerConfig = triggerConfig
            self.currentRunId = currentRunId
            self.metadata = metadata
            self.closedAt = closedAt
            self.closedReason = closedReason
            self.expiresAt = expiresAt
        }
    }
}
