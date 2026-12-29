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

extension TriggerDevContracts.API.V1.Waitpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            var callback: TriggerDevContracts.API.V1.Waitpoints.Tokens.Callback { get }
            func list(_ query: TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListWaitpointTokensResult
            func create(_ request: TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Create) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CreateWaitpointTokenResponse
            func complete(
                waitpointId: String,
                _ request: TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Complete
            ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CompleteWaitpointTokenResponse
            func get(waitpointId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.WaitpointTokenObject
        }
    }
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/waitpoints/tokens"
        HTTP.Query.form(TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/waitpoints/tokens"
        HTTP.Body.json(TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Create.self)
    }
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.Complete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/waitpoints/tokens"
        \.waitpointId
        "complete"
        HTTP.Body.json(TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Complete.self)
    }
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/waitpoints/tokens"
        \.waitpointId
    }
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[after]")
        public var pageAfter: String?
        @Named("page[before]")
        public var pageBefore: String?
        @Named("filter[status]")
        public var filterStatus: String?
        @Named("filter[idempotencyKey]")
        public var filterIdempotencyKey: String?
        @Named("filter[tags]")
        public var filterTags: String?
        @Named("filter[createdAt][period]")
        public var filterCreatedAtPeriod: String?
        @Named("filter[createdAt][from]")
        public var filterCreatedAtFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[createdAt][to]")
        public var filterCreatedAtTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            pageSize: Int64? = nil,
            pageAfter: String? = nil,
            pageBefore: String? = nil,
            filterStatus: String? = nil,
            filterIdempotencyKey: String? = nil,
            filterTags: String? = nil,
            filterCreatedAtPeriod: String? = nil,
            filterCreatedAtFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterCreatedAtTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.pageSize = pageSize
            self.pageAfter = pageAfter
            self.pageBefore = pageBefore
            self.filterStatus = filterStatus
            self.filterIdempotencyKey = filterIdempotencyKey
            self.filterTags = filterTags
            self.filterCreatedAtPeriod = filterCreatedAtPeriod
            self.filterCreatedAtFrom = filterCreatedAtFrom
            self.filterCreatedAtTo = filterCreatedAtTo
        }
    }
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("idempotencyKey")
        public var idempotencyKey: String?
        @Named("idempotencyKeyTTL")
        public var idempotencyKeyTtl: String?
        public var timeout: String?
        public var tags: TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Create.Tags?

        public init(idempotencyKey: String? = nil, idempotencyKeyTtl: String? = nil, timeout: String? = nil, tags: TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Create.Tags? = nil) {
            self.idempotencyKey = idempotencyKey
            self.idempotencyKeyTtl = idempotencyKeyTtl
            self.timeout = timeout
            self.tags = tags
        }
    }
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Complete: Hashable, Sendable, JSON.Coded {
        public var data: JSON?

        public init(data: JSON? = nil) {
            self.data = data
        }
    }
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Create.Tags {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.Request.Create {
    public enum Tags: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
