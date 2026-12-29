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
    public struct ConcurrencyLimits: ConcurrencyLimits.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.List
            func get(name: String, _ query: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.GetQuery) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.Get
            func override(
                name: String,
                _ request: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody
            ) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.Override
            func pause(name: String, _ request: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Pause) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ConcurrencyLimitObject
            func reset(
                name: String,
                _ request: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Reset
            ) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.Reset
        }
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits: HTTP.Interface {}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/concurrency-limits"
        HTTP.Query.form(TriggerDevContracts.API.V1.ConcurrencyLimits.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/concurrency-limits"
        \.name
        HTTP.Query.form(TriggerDevContracts.API.V1.ConcurrencyLimits.Request.GetQuery.self)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Override: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/concurrency-limits"
        \.name
        "override"
        HTTP.Body.json(TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.self)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/concurrency-limits"
        \.name
        "pause"
        HTTP.Body.json(TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Pause.self)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Reset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/concurrency-limits"
        \.name
        "reset"
        HTTP.Body.json(TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Reset.self)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request {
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

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("concurrencyKey")
        public var concurrencyKey: String?

        public init(concurrencyKey: String? = nil) {
            self.concurrencyKey = concurrencyKey
        }
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request {
    public enum OverrideBody: Hashable, Sendable, JSON.Coded {
        indirect case limitBounds(TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.LimitBounds)
        indirect case perKeyCap(TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.PerKeyCap)
        case other(JSON)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pause: Hashable, Sendable, JSON.Coded {
        public var action: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Pause.Action

        public init(action: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Pause.Action) {
            self.action = action
        }
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reset: Hashable, Sendable, JSON.Coded {
        @Named("concurrencyKey")
        public var concurrencyKey: String?

        public init(concurrencyKey: String? = nil) {
            self.concurrencyKey = concurrencyKey
        }
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [`Trigger Dev`.ConcurrencyLimitObject]?
        public var pagination: TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.List.Pagination?

        public init(data: [`Trigger Dev`.ConcurrencyLimitObject]? = nil, pagination: TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.List.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case concurrencyLimitObject(`Trigger Dev`.ConcurrencyLimitObject)
        indirect case concurrencyLimitKeyObject(`Trigger Dev`.ConcurrencyLimitKeyObject)
        case other(JSON)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Reply {
    public enum Override: Hashable, Sendable, JSON.Coded {
        indirect case concurrencyLimitObject(`Trigger Dev`.ConcurrencyLimitObject)
        indirect case concurrencyLimitKeyObject(`Trigger Dev`.ConcurrencyLimitKeyObject)
        case other(JSON)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Reply {
    public enum Reset: Hashable, Sendable, JSON.Coded {
        indirect case concurrencyLimitObject(`Trigger Dev`.ConcurrencyLimitObject)
        indirect case concurrencyLimitKeyObject(`Trigger Dev`.ConcurrencyLimitKeyObject)
        case other(JSON)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("currentPage")
        public var currentPage: Int64?
        @Named("totalPages")
        public var totalPages: Int64?
        public var count: Int64?

        public init(currentPage: Int64? = nil, totalPages: Int64? = nil, count: Int64? = nil) {
            self.currentPage = currentPage
            self.totalPages = totalPages
            self.count = count
        }
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.Get {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && `Trigger Dev`.has(json, ["id", "name", "perKey", "total", "running", "queued"]) {
                    return .concurrencyLimitObject(try `Trigger Dev`.ConcurrencyLimitObject.coder.parse(json: json))
                }
                if json.isObject && `Trigger Dev`.has(json, ["name", "concurrencyKey", "perKey", "running", "paused"]) {
                    return .concurrencyLimitKeyObject(try `Trigger Dev`.ConcurrencyLimitKeyObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .concurrencyLimitObject(let value): try `Trigger Dev`.ConcurrencyLimitObject.coder.json(value)
                case .concurrencyLimitKeyObject(let value): try `Trigger Dev`.ConcurrencyLimitKeyObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.PerKeyCap.Ttl {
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

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.PerKeyCap {
    public enum Ttl: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && `Trigger Dev`.has(json, ["concurrencyKey", "perKey"]) {
                    return .perKeyCap(try TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.PerKeyCap.coder.parse(json: json))
                }
                if json.isObject { return .limitBounds(try TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.LimitBounds.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .limitBounds(let value): try TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.LimitBounds.coder.json(value)
                case .perKeyCap(let value): try TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.PerKeyCap.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LimitBounds: Hashable, Sendable, JSON.Coded {
        @Named("perKey")
        public var perKey: Int64?
        public var total: Int64?

        public init(perKey: Int64? = nil, total: Int64? = nil) {
            self.perKey = perKey
            self.total = total
        }
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerKeyCap: Hashable, Sendable, JSON.Coded {
        @Named("concurrencyKey")
        public var concurrencyKey: String
        @Named("perKey")
        public var perKey: Int64
        public var ttl: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.PerKeyCap.Ttl?

        public init(concurrencyKey: String, perKey: Int64, ttl: TriggerDevContracts.API.V1.ConcurrencyLimits.Request.OverrideBody.PerKeyCap.Ttl? = nil) {
            self.concurrencyKey = concurrencyKey
            self.perKey = perKey
            self.ttl = ttl
        }
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.Override {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && `Trigger Dev`.has(json, ["id", "name", "perKey", "total", "running", "queued"]) {
                    return .concurrencyLimitObject(try `Trigger Dev`.ConcurrencyLimitObject.coder.parse(json: json))
                }
                if json.isObject && `Trigger Dev`.has(json, ["name", "concurrencyKey", "perKey", "running", "paused"]) {
                    return .concurrencyLimitKeyObject(try `Trigger Dev`.ConcurrencyLimitKeyObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .concurrencyLimitObject(let value): try `Trigger Dev`.ConcurrencyLimitObject.coder.json(value)
                case .concurrencyLimitKeyObject(let value): try `Trigger Dev`.ConcurrencyLimitKeyObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Pause.Action {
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

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Request.Pause {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pause
        case resume
        case other(String)
    }
}

extension TriggerDevContracts.API.V1.ConcurrencyLimits.Reply.Reset {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && `Trigger Dev`.has(json, ["id", "name", "perKey", "total", "running", "queued"]) {
                    return .concurrencyLimitObject(try `Trigger Dev`.ConcurrencyLimitObject.coder.parse(json: json))
                }
                if json.isObject && `Trigger Dev`.has(json, ["name", "concurrencyKey", "perKey", "running", "paused"]) {
                    return .concurrencyLimitKeyObject(try `Trigger Dev`.ConcurrencyLimitKeyObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .concurrencyLimitObject(let value): try `Trigger Dev`.ConcurrencyLimitObject.coder.json(value)
                case .concurrencyLimitKeyObject(let value): try `Trigger Dev`.ConcurrencyLimitKeyObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
