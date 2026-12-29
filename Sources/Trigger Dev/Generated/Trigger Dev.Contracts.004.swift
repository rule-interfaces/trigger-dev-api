public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(runId: String) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Runs.Events.Reply.Get
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Events: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Runs.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/runs"
        \.runId
        "events"
    }
}

extension TriggerDevContracts.API.V1.Runs.Events {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Runs.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var events: [TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events]?

        public init(events: [TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events]? = nil) {
            self.events = events
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRACE": .trace
            case "DEBUG": .debug
            case "LOG": .log
            case "INFO": .info
            case "WARN": .warn
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trace: "TRACE"
        case .debug: "DEBUG"
        case .log: "LOG"
        case .info: "INFO"
        case .warn: "WARN"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "INTERNAL": .`internal`
            case "SERVER": .server
            case "CLIENT": .client
            case "PRODUCER": .producer
            case "CONSUMER": .consumer
            case "UNRECOGNIZED": .unrecognized
            case "LOG": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .`internal`: "INTERNAL"
        case .server: "SERVER"
        case .client: "CLIENT"
        case .producer: "PRODUCER"
        case .consumer: "CONSUMER"
        case .unrecognized: "UNRECOGNIZED"
        case .log: "LOG"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Style {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accessory: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var style: String?

        public init(text: String? = nil, style: String? = nil) {
            self.text = text
            self.style = style
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case debug
        case log
        case info
        case warn
        case error
        case other(String)
    }
}

extension TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case `internal`
        case server
        case client
        case producer
        case consumer
        case unrecognized
        case log
        case other(String)
    }
}

extension TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsValue: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var properties: JSON?

        public init(name: String? = nil, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, properties: JSON? = nil) {
            self.name = name
            self.time = time
            self.properties = properties
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Style: Hashable, Sendable, JSON.Coded {
        public var icon: String?
        public var variant: String?
        public var accessory: TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Style.Accessory?

        public init(icon: String? = nil, variant: String? = nil, accessory: TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Style.Accessory? = nil) {
            self.icon = icon
            self.variant = variant
            self.accessory = accessory
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Events.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        @Named("spanId")
        public var spanId: String?
        @Named("parentId")
        public var parentId: String?
        @Named("runId")
        public var runId: String?
        public var message: String?
        @Named("startTime")
        public var startTime: String?
        public var duration: Double?
        @Named("isError")
        public var isError: Bool?
        @Named("isPartial")
        public var isPartial: Bool?
        @Named("isCancelled")
        public var isCancelled: Bool?
        public var level: TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Level?
        public var kind: TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Kind?
        @Named("attemptNumber")
        public var attemptNumber: Double?
        @Named("taskSlug")
        public var taskSlug: String?
        public var events: [TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.EventsValue]?
        public var style: TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Style?

        public init(
            spanId: String? = nil,
            parentId: String? = nil,
            runId: String? = nil,
            message: String? = nil,
            startTime: String? = nil,
            duration: Double? = nil,
            isError: Bool? = nil,
            isPartial: Bool? = nil,
            isCancelled: Bool? = nil,
            level: TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Level? = nil,
            kind: TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Kind? = nil,
            attemptNumber: Double? = nil,
            taskSlug: String? = nil,
            events: [TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.EventsValue]? = nil,
            style: TriggerDevContracts.API.V1.Runs.Events.Reply.Get.Events.Style? = nil
        ) {
            self.spanId = spanId
            self.parentId = parentId
            self.runId = runId
            self.message = message
            self.startTime = startTime
            self.duration = duration
            self.isError = isError
            self.isPartial = isPartial
            self.isCancelled = isCancelled
            self.level = level
            self.kind = kind
            self.attemptNumber = attemptNumber
            self.taskSlug = taskSlug
            self.events = events
            self.style = style
        }
    }
}
