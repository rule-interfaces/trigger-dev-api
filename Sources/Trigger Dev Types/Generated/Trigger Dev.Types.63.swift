import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake)
    public struct WebhookDeliveryTarget: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: `Trigger Dev`.WebhookDeliveryTarget.TypeValue
        public var status: `Trigger Dev`.WebhookDeliveryTarget.Status
        public var reason: String?
        public var error: String?
        @Named("runId")
        public var runId: String?
        @Named("sessionId")
        public var sessionId: String?
        public var waiters: `Trigger Dev`.WebhookDeliveryTarget.Waiters?

        public init(
            id: String,
            type: `Trigger Dev`.WebhookDeliveryTarget.TypeValue,
            status: `Trigger Dev`.WebhookDeliveryTarget.Status,
            reason: String? = nil,
            error: String? = nil,
            runId: String? = nil,
            sessionId: String? = nil,
            waiters: `Trigger Dev`.WebhookDeliveryTarget.Waiters? = nil
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.reason = reason
            self.error = error
            self.runId = runId
            self.sessionId = sessionId
            self.waiters = waiters
        }
    }
}

extension `Trigger Dev`.WebhookDeliveryTarget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "task": .task
            case "session": .session
            case "waiter": .waiter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .task: "task"
        case .session: "session"
        case .waiter: "waiter"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.WebhookDeliveryTarget.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "succeeded": .succeeded
            case "failed": .failed
            case "filtered": .filtered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .filtered: "filtered"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.WebhookDeliveryTarget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case task
        case session
        case waiter
        case other(String)
    }
}

extension `Trigger Dev`.WebhookDeliveryTarget {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case succeeded
        case failed
        case filtered
        case other(String)
    }
}

extension `Trigger Dev`.WebhookDeliveryTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Waiters: Hashable, Sendable, JSON.Coded {
        public var matched: Int64
        public var resumed: Int64
        public var failed: Int64

        public init(matched: Int64, resumed: Int64, failed: Int64) {
            self.matched = matched
            self.resumed = resumed
            self.failed = failed
        }
    }
}
