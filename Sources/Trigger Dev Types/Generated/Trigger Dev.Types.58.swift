public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRunItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: `Trigger Dev`.ListRunItem.Status
        @Named("taskIdentifier")
        public var taskIdentifier: String
        public var env: `Trigger Dev`.ListRunItem.Env
        @Named("isTest")
        public var isTest: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String?
        @Named("idempotencyKey")
        public var idempotencyKey: String?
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
        @Named("costInCents")
        public var costInCents: Double?
        @Named("baseCostInCents")
        public var baseCostInCents: Double?
        @Named("durationMs")
        public var durationMs: Double?

        public init(
            id: String,
            status: `Trigger Dev`.ListRunItem.Status,
            taskIdentifier: String,
            env: `Trigger Dev`.ListRunItem.Env,
            isTest: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String? = nil,
            idempotencyKey: String? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            delayedUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ttl: `Trigger Dev`.TTL? = nil,
            expiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [String]? = nil,
            costInCents: Double? = nil,
            baseCostInCents: Double? = nil,
            durationMs: Double? = nil
        ) {
            self.id = id
            self.status = status
            self.taskIdentifier = taskIdentifier
            self.env = env
            self.isTest = isTest
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.version = version
            self.idempotencyKey = idempotencyKey
            self.startedAt = startedAt
            self.finishedAt = finishedAt
            self.delayedUntil = delayedUntil
            self.ttl = ttl
            self.expiredAt = expiredAt
            self.tags = tags
            self.costInCents = costInCents
            self.baseCostInCents = baseCostInCents
            self.durationMs = durationMs
        }
    }
}

extension `Trigger Dev`.ListRunItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_VERSION": .pendingVersion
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

extension `Trigger Dev`.ListRunItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingVersion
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

extension `Trigger Dev`.ListRunItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Env: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var user: String?

        public init(id: String, name: String, user: String? = nil) {
            self.id = id
            self.name = name
            self.user = user
        }
    }
}
