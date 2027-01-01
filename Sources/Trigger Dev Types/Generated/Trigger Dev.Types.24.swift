import Coder_Macros
public import JSON
public import JSON_Macros

extension `Trigger Dev` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchTriggerTaskRequestBodyItem: Hashable, Sendable, JSON.Coded {
        public var task: String
        public var payload: JSON?
        public var context: JSON?
        public var options: `Trigger Dev`.BatchTriggerTaskRequestBodyItem.Options?

        public init(task: String, payload: JSON? = nil, context: JSON? = nil, options: `Trigger Dev`.BatchTriggerTaskRequestBodyItem.Options? = nil) {
            self.task = task
            self.payload = payload
            self.context = context
            self.options = options
        }
    }
}

extension `Trigger Dev`.BatchTriggerTaskRequestBodyItem.Options.Machine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "micro": .micro
            case "small-1x": .small1X
            case "small-2x": .small2X
            case "medium-1x": .medium1X
            case "medium-2x": .medium2X
            case "large-1x": .large1X
            case "large-2x": .large2X
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .micro: "micro"
        case .small1X: "small-1x"
        case .small2X: "small-2x"
        case .medium1X: "medium-1x"
        case .medium2X: "medium-2x"
        case .large1X: "large-1x"
        case .large2X: "large-2x"
        case .other(let value): value
        }
    }
}

extension `Trigger Dev`.BatchTriggerTaskRequestBodyItem.Options {
    public enum Machine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case micro
        case small1X
        case small2X
        case medium1X
        case medium2X
        case large1X
        case large2X
        case other(String)
    }
}

extension `Trigger Dev`.BatchTriggerTaskRequestBodyItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var queue: `Trigger Dev`.QueueOptions?
        @Named("concurrencyKey")
        public var concurrencyKey: String?
        @Named("idempotencyKey")
        public var idempotencyKey: String?
        public var ttl: `Trigger Dev`.TTL?
        public var delay: String?
        public var tags: `Trigger Dev`.RunTags?
        public var machine: `Trigger Dev`.BatchTriggerTaskRequestBodyItem.Options.Machine?

        public init(
            queue: `Trigger Dev`.QueueOptions? = nil,
            concurrencyKey: String? = nil,
            idempotencyKey: String? = nil,
            ttl: `Trigger Dev`.TTL? = nil,
            delay: String? = nil,
            tags: `Trigger Dev`.RunTags? = nil,
            machine: `Trigger Dev`.BatchTriggerTaskRequestBodyItem.Options.Machine? = nil
        ) {
            self.queue = queue
            self.concurrencyKey = concurrencyKey
            self.idempotencyKey = idempotencyKey
            self.ttl = ttl
            self.delay = delay
            self.tags = tags
            self.machine = machine
        }
    }
}
