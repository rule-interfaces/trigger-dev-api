import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var batch: TriggerDevContracts.API.V1.Tasks.Batch { get }
            func trigger(taskIdentifier: String, _ request: TriggerDevContracts.API.V1.Tasks.Request.Trigger) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.TriggerTaskResponse
            func triggerBatch(taskIdentifier: String, _ request: TriggerDevContracts.API.V1.Tasks.Request.TriggerBatch) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.BatchTriggerTaskResponse
        }
    }
}

extension TriggerDevContracts.API.V1.Tasks: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Tasks.Trigger: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/tasks"
        \.taskIdentifier
        "trigger"
        HTTP.Body.json(TriggerDevContracts.API.V1.Tasks.Request.Trigger.self)
    }
}

extension TriggerDevContracts.API.V1.Tasks.TriggerBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/tasks"
        \.taskIdentifier
        "batch"
        HTTP.Body.json(TriggerDevContracts.API.V1.Tasks.Request.TriggerBatch.self)
    }
}

extension TriggerDevContracts.API.V1.Tasks {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var payload: JSON?
        public var context: JSON?
        public var options: TriggerDevContracts.API.V1.Tasks.Request.Trigger.Options?

        public init(payload: JSON? = nil, context: JSON? = nil, options: TriggerDevContracts.API.V1.Tasks.Request.Trigger.Options? = nil) {
            self.payload = payload
            self.context = context
            self.options = options
        }
    }
}

extension TriggerDevContracts.API.V1.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerBatch: Hashable, Sendable, JSON.Coded {
        public var items: [`Trigger Dev`.TriggerTaskRequestBody]

        public init(items: [`Trigger Dev`.TriggerTaskRequestBody]) {
            self.items = items
        }
    }
}

extension TriggerDevContracts.API.V1.Tasks.Request.Trigger.Options.Machine {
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

extension TriggerDevContracts.API.V1.Tasks.Request.Trigger.Options {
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

extension TriggerDevContracts.API.V1.Tasks.Request.Trigger {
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
        public var machine: TriggerDevContracts.API.V1.Tasks.Request.Trigger.Options.Machine?

        public init(
            queue: `Trigger Dev`.QueueOptions? = nil,
            concurrencyKey: String? = nil,
            idempotencyKey: String? = nil,
            ttl: `Trigger Dev`.TTL? = nil,
            delay: String? = nil,
            tags: `Trigger Dev`.RunTags? = nil,
            machine: TriggerDevContracts.API.V1.Tasks.Request.Trigger.Options.Machine? = nil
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
