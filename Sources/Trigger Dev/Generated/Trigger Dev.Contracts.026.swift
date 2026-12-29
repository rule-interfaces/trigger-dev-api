import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queues: Queues.Interface, Sendable {
        public protocol Interface {
            var concurrency: TriggerDevContracts.API.V1.Queues.Concurrency { get }
            func list(_ query: TriggerDevContracts.API.V1.Queues.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListQueuesResult
            func get(queueParam: String, _ query: TriggerDevContracts.API.V1.Queues.Request.GetQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.QueueObject
            func pause(queueParam: String, _ request: TriggerDevContracts.API.V1.Queues.Request.Pause) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.QueueObject
        }
    }
}

extension TriggerDevContracts.API.V1.Queues: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Queues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/queues"
        HTTP.Query.form(TriggerDevContracts.API.V1.Queues.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Queues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/queues"
        \.queueParam
        HTTP.Query.form(TriggerDevContracts.API.V1.Queues.Request.GetQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Queues.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/queues"
        \.queueParam
        "pause"
        HTTP.Body.json(TriggerDevContracts.API.V1.Queues.Request.Pause.self)
    }
}

extension TriggerDevContracts.API.V1.Queues {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Queues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("perPage")
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension TriggerDevContracts.API.V1.Queues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: TriggerDevContracts.API.V1.Queues.Request.GetQuery.TypeValue?

        public init(type: TriggerDevContracts.API.V1.Queues.Request.GetQuery.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension TriggerDevContracts.API.V1.Queues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pause: Hashable, Sendable, JSON.Coded {
        public var action: TriggerDevContracts.API.V1.Queues.Request.Pause.Action
        public var type: TriggerDevContracts.API.V1.Queues.Request.Pause.TypeValue?

        public init(action: TriggerDevContracts.API.V1.Queues.Request.Pause.Action, type: TriggerDevContracts.API.V1.Queues.Request.Pause.TypeValue? = nil) {
            self.action = action
            self.type = type
        }
    }
}

extension TriggerDevContracts.API.V1.Queues.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension TriggerDevContracts.API.V1.Queues.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case task
        case custom
    }
}

extension TriggerDevContracts.API.V1.Queues.Request.Pause.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "id": .id
            case "task": .task
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .id: "id"
        case .task: "task"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Queues.Request.Pause.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pause": .pause
            case "resume": .resume
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pause: "pause"
        case .resume: "resume"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Queues.Request.Pause {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case task
        case custom
        case other(String)
    }
}

extension TriggerDevContracts.API.V1.Queues.Request.Pause {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pause
        case resume
        case other(String)
    }
}
