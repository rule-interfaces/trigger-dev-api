public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommonRunObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: `Trigger Dev`.CommonRunObject.Status
        @Named("taskIdentifier")
        public var taskIdentifier: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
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
        public var ttl: `Trigger Dev`.TTL?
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
        public var triggerFunction: `Trigger Dev`.CommonRunObject.TriggerFunction?

        public init(
            id: String,
            status: `Trigger Dev`.CommonRunObject.Status,
            taskIdentifier: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String? = nil,
            idempotencyKey: String? = nil,
            isTest: Bool? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            delayedUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ttl: `Trigger Dev`.TTL? = nil,
            expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [String]? = nil,
            metadata: JSON? = nil,
            costInCents: Double? = nil,
            baseCostInCents: Double? = nil,
            durationMs: Double? = nil,
            depth: Int64? = nil,
            batchId: String? = nil,
            triggerFunction: `Trigger Dev`.CommonRunObject.TriggerFunction? = nil
        ) {
            self.id = id
            self.status = status
            self.taskIdentifier = taskIdentifier
            self.createdAt = createdAt
            self.updatedAt = updatedAt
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
        }
    }
}

extension `Trigger Dev`.CommonRunObject.Status {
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

extension `Trigger Dev`.CommonRunObject.TriggerFunction {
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

extension `Trigger Dev`.CommonRunObject {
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

extension `Trigger Dev`.CommonRunObject {
    public enum TriggerFunction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trigger
        case triggerAndWait
        case batchTrigger
        case batchTriggerAndWait
        case other(String)
    }
}
