public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var trace: TriggerDevContracts.API.V1.Runs.Trace { get }
            var events: TriggerDevContracts.API.V1.Runs.Events { get }
            var metadata: TriggerDevContracts.API.V1.Runs.Metadata { get }
            var result: TriggerDevContracts.API.V1.Runs.Result { get }
            func replay(runId: String, _ request: TriggerDevContracts.API.V1.Runs.Request.Replay) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Runs.Reply.Replay
            func tags(runId: String, _ request: TriggerDevContracts.API.V1.Runs.Request.Tags) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Runs.Reply.Tags
            func reschedule(runId: String, _ request: TriggerDevContracts.API.V1.Runs.Request.Reschedule) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.RetrieveRunResponse
            func list(_ query: TriggerDevContracts.API.V1.Runs.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListRunsResult
        }
    }
}

extension TriggerDevContracts.API.V1.Runs: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Runs.Replay: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs"
        \.runId
        "replay"
        HTTP.Body.json(TriggerDevContracts.API.V1.Runs.Request.Replay.self)
    }
}

extension TriggerDevContracts.API.V1.Runs.Tags: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs"
        \.runId
        "tags"
        HTTP.Body.json(TriggerDevContracts.API.V1.Runs.Request.Tags.self)
    }
}

extension TriggerDevContracts.API.V1.Runs.Reschedule: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs"
        \.runId
        "reschedule"
        HTTP.Body.json(TriggerDevContracts.API.V1.Runs.Request.Reschedule.self)
    }
}

extension TriggerDevContracts.API.V1.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/runs"
        HTTP.Query.form(TriggerDevContracts.API.V1.Runs.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Runs {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replay: Hashable, Sendable, JSON.Coded {
        public var payload: JSON?
        @Named("payloadType")
        public var payloadType: TriggerDevContracts.API.V1.Runs.Request.Replay.PayloadType?
        public var metadata: JSON?
        public var tags: `Trigger Dev`.RunTags?
        public var queue: String?
        @Named("concurrencyKey")
        public var concurrencyKey: String?
        public var machine: TriggerDevContracts.API.V1.Runs.Request.Replay.Machine?
        public var version: String?
        public var region: String?
        public var delay: String?
        public var ttl: TriggerDevContracts.API.V1.Runs.Request.Replay.Ttl?
        @Named("idempotencyKey")
        public var idempotencyKey: String?
        @Named("idempotencyKeyTTL")
        public var idempotencyKeyTtl: String?
        @Named("maxAttempts")
        public var maxAttempts: Int64?
        @Named("maxDuration")
        public var maxDuration: Double?
        public var priority: Double?

        public init(
            payload: JSON? = nil,
            payloadType: TriggerDevContracts.API.V1.Runs.Request.Replay.PayloadType? = nil,
            metadata: JSON? = nil,
            tags: `Trigger Dev`.RunTags? = nil,
            queue: String? = nil,
            concurrencyKey: String? = nil,
            machine: TriggerDevContracts.API.V1.Runs.Request.Replay.Machine? = nil,
            version: String? = nil,
            region: String? = nil,
            delay: String? = nil,
            ttl: TriggerDevContracts.API.V1.Runs.Request.Replay.Ttl? = nil,
            idempotencyKey: String? = nil,
            idempotencyKeyTtl: String? = nil,
            maxAttempts: Int64? = nil,
            maxDuration: Double? = nil,
            priority: Double? = nil
        ) {
            self.payload = payload
            self.payloadType = payloadType
            self.metadata = metadata
            self.tags = tags
            self.queue = queue
            self.concurrencyKey = concurrencyKey
            self.machine = machine
            self.version = version
            self.region = region
            self.delay = delay
            self.ttl = ttl
            self.idempotencyKey = idempotencyKey
            self.idempotencyKeyTtl = idempotencyKeyTtl
            self.maxAttempts = maxAttempts
            self.maxDuration = maxDuration
            self.priority = priority
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var tags: `Trigger Dev`.RunTags

        public init(tags: `Trigger Dev`.RunTags) {
            self.tags = tags
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reschedule: Hashable, Sendable, JSON.Coded {
        public var delay: TriggerDevContracts.API.V1.Runs.Request.Reschedule.Delay?

        public init(delay: TriggerDevContracts.API.V1.Runs.Request.Reschedule.Delay? = nil) {
            self.delay = delay
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: TriggerDevContracts.API.V1.Runs.Request.ListQuery.Page?
        public var filter: `Trigger Dev`.CommonRunsFilterIndexedForm?

        public init(page: TriggerDevContracts.API.V1.Runs.Request.ListQuery.Page? = nil, filter: `Trigger Dev`.CommonRunsFilterIndexedForm? = nil) {
            self.page = page
            self.filter = filter
        }
    }
}

extension TriggerDevContracts.API.V1.Runs {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replay: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Request.Replay.PayloadType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application/json": .applicationJson
            case "application/super+json": .applicationSuperJson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applicationJson: "application/json"
        case .applicationSuperJson: "application/super+json"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Runs.Request.Replay.Machine {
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

extension TriggerDevContracts.API.V1.Runs.Request.Replay.Ttl {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDevContracts.API.V1.Runs.Request.Replay {
    public enum PayloadType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applicationJson
        case applicationSuperJson
        case other(String)
    }
}

extension TriggerDevContracts.API.V1.Runs.Request.Replay {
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

extension TriggerDevContracts.API.V1.Runs.Request.Replay {
    public enum Ttl: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension TriggerDevContracts.API.V1.Runs.Request.Reschedule.Delay {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDevContracts.API.V1.Runs.Request.Reschedule {
    public enum Delay: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(JSON)
    }
}

extension TriggerDevContracts.API.V1.Runs.Request.ListQuery {
    @Form(keys: .snake)
    public struct Page: Hashable, Sendable, Form.Coded {
        public var size: Int64?
        public var after: String?
        public var before: String?

        public init(size: Int64? = nil, after: String? = nil, before: String? = nil) {
            self.size = size
            self.after = after
            self.before = before
        }
    }
}
