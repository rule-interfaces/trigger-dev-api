public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension TriggerDev {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveRunResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: TriggerDev.RetrieveRunResponse.Status
        @Named("taskIdentifier")
        public var taskIdentifier: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("attemptCount")
        public var attemptCount: Int64
        public var attempts: [TriggerDev.RetrieveRunResponse.Attempts]
        public var version: String?
        @Named("idempotencyKey")
        public var idempotencyKey: String?
        @Named("isTest")
        public var isTest: Bool?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("finishedAt")
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("delayedUntil")
        public var delayedUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ttl: String?
        @Named("expiredAt")
        public var expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tags: [String]?
        public var metadata: JSON?
        @Named("costInCents")
        public var costInCents: Double?
        @Named("baseCostInCents")
        public var baseCostInCents: Double?
        @Named("durationMs")
        public var durationMs: Double?
        public var depth: Int64?
        @Named("batchId")
        public var batchId: String?
        @Named("triggerFunction")
        public var triggerFunction: TriggerDev.RetrieveRunResponse.TriggerFunction?
        public var payload: JSON?
        @Named("payloadPresignedUrl")
        public var payloadPresignedUrl: String?
        public var output: JSON?
        @Named("outputPresignedUrl")
        public var outputPresignedUrl: String?
        @Named("relatedRuns")
        public var relatedRuns: TriggerDev.RetrieveRunResponse.RelatedRuns?
        public var schedule: TriggerDev.RetrieveRunResponse.Schedule?
        public var error: TriggerDev.SerializedError?

        @inline(never)
        public init(
            id: String,
            status: TriggerDev.RetrieveRunResponse.Status,
            taskIdentifier: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            attemptCount: Int64,
            attempts: [TriggerDev.RetrieveRunResponse.Attempts],
            version: String? = nil,
            idempotencyKey: String? = nil,
            isTest: Bool? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            delayedUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ttl: String? = nil,
            expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [String]? = nil,
            metadata: JSON? = nil,
            costInCents: Double? = nil,
            baseCostInCents: Double? = nil,
            durationMs: Double? = nil,
            depth: Int64? = nil,
            batchId: String? = nil,
            triggerFunction: TriggerDev.RetrieveRunResponse.TriggerFunction? = nil,
            payload: JSON? = nil,
            payloadPresignedUrl: String? = nil,
            output: JSON? = nil,
            outputPresignedUrl: String? = nil,
            relatedRuns: TriggerDev.RetrieveRunResponse.RelatedRuns? = nil,
            schedule: TriggerDev.RetrieveRunResponse.Schedule? = nil,
            error: TriggerDev.SerializedError? = nil
        ) {
            self.id = id
            self.status = status
            self.taskIdentifier = taskIdentifier
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.attemptCount = attemptCount
            self.attempts = attempts
            self.version = version
            self.idempotencyKey = idempotencyKey
            self.isTest = isTest
            self.startedAt = startedAt
            self.finishedAt = finishedAt
            self.delayedUntil = delayedUntil
            self.ttl = ttl
            self.expiredAt = expiredAt
            self.tags = tags
            self.metadata = metadata
            self.costInCents = costInCents
            self.baseCostInCents = baseCostInCents
            self.durationMs = durationMs
            self.depth = depth
            self.batchId = batchId
            self.triggerFunction = triggerFunction
            self.payload = payload
            self.payloadPresignedUrl = payloadPresignedUrl
            self.output = output
            self.outputPresignedUrl = outputPresignedUrl
            self.relatedRuns = relatedRuns
            self.schedule = schedule
            self.error = error
        }
    }
}

extension TriggerDev.RetrieveRunResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_VERSION": .pendingVersion
            case "DELAYED": .delayed
            case "QUEUED": .queued
            case "EXECUTING": .executing
            case "REATTEMPTING": .reattempting
            case "FROZEN": .frozen
            case "COMPLETED": .completed
            case "CANCELED": .canceled
            case "FAILED": .failed
            case "CRASHED": .crashed
            case "INTERRUPTED": .interrupted
            case "SYSTEM_FAILURE": .systemFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingVersion: "PENDING_VERSION"
        case .delayed: "DELAYED"
        case .queued: "QUEUED"
        case .executing: "EXECUTING"
        case .reattempting: "REATTEMPTING"
        case .frozen: "FROZEN"
        case .completed: "COMPLETED"
        case .canceled: "CANCELED"
        case .failed: "FAILED"
        case .crashed: "CRASHED"
        case .interrupted: "INTERRUPTED"
        case .systemFailure: "SYSTEM_FAILURE"
        case .other(let value): value
        }
    }
}

extension TriggerDev.RetrieveRunResponse.TriggerFunction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trigger": .trigger
            case "triggerAndWait": .triggerAndWait
            case "batchTrigger": .batchTrigger
            case "batchTriggerAndWait": .batchTriggerAndWait
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trigger: "trigger"
        case .triggerAndWait: "triggerAndWait"
        case .batchTrigger: "batchTrigger"
        case .batchTriggerAndWait: "batchTriggerAndWait"
        case .other(let value): value
        }
    }
}

extension TriggerDev.RetrieveRunResponse.Schedule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Generator: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var expression: String?
        public var description: String?

        public init(type: String? = nil, expression: String? = nil, description: String? = nil) {
            self.type = type
            self.expression = expression
            self.description = description
        }
    }
}

extension TriggerDev.RetrieveRunResponse.Attempts.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "EXECUTING": .executing
            case "PAUSED": .paused
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELED": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .executing: "EXECUTING"
        case .paused: "PAUSED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .canceled: "CANCELED"
        case .other(let value): value
        }
    }
}

extension TriggerDev.RetrieveRunResponse.Attempts {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case executing
        case paused
        case completed
        case failed
        case canceled
        case other(String)
    }
}

extension TriggerDev.RetrieveRunResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingVersion
        case delayed
        case queued
        case executing
        case reattempting
        case frozen
        case completed
        case canceled
        case failed
        case crashed
        case interrupted
        case systemFailure
        case other(String)
    }
}

extension TriggerDev.RetrieveRunResponse {
    public enum TriggerFunction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case triggerAndWait
        case batchTrigger
        case batchTriggerAndWait
        case other(String)
    }
}

extension TriggerDev.RetrieveRunResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedRuns: Hashable, Sendable, JSON.Coded {
        public var root: TriggerDev.CommonRunObject?
        public var parent: TriggerDev.CommonRunObject?
        public var children: [TriggerDev.CommonRunObject]?

        @inline(never)
        public init(root: TriggerDev.CommonRunObject? = nil, parent: TriggerDev.CommonRunObject? = nil, children: [TriggerDev.CommonRunObject]? = nil) {
            self.root = root
            self.parent = parent
            self.children = children
        }
    }
}

extension TriggerDev.RetrieveRunResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var generator: TriggerDev.RetrieveRunResponse.Schedule.Generator
        @Named("externalId")
        public var externalId: String?
        @Named("deduplicationKey")
        public var deduplicationKey: String?

        public init(id: String, generator: TriggerDev.RetrieveRunResponse.Schedule.Generator, externalId: String? = nil, deduplicationKey: String? = nil) {
            self.id = id
            self.generator = generator
            self.externalId = externalId
            self.deduplicationKey = deduplicationKey
        }
    }
}

extension TriggerDev.RetrieveRunResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attempts: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: TriggerDev.RetrieveRunResponse.Attempts.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var error: TriggerDev.SerializedError?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            status: TriggerDev.RetrieveRunResponse.Attempts.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            error: TriggerDev.SerializedError? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.error = error
            self.startedAt = startedAt
            self.completedAt = completedAt
        }
    }
}
