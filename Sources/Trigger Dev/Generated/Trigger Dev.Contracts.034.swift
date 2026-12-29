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

extension TriggerDevContracts.API.V1.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoints: Endpoints.Interface, Sendable {
        public protocol Interface {
            var secret: TriggerDevContracts.API.V1.Webhooks.Endpoints.Secret { get }
            func list(_ query: TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListWebhookEndpointsResult
            func get(endpointId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.WebhookEndpointDetailObject
            func enable(endpointId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.WebhookEndpointDetailObject
            func disable(endpointId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.WebhookEndpointDetailObject
            func rotateSecret(
                endpointId: String,
                _ request: TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.RotateSecret
            ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.RotateWebhookEndpointSecretResponse
            func waiters(endpointId: String, _ request: TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CreateWebhookWaiterResponse
        }
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/webhooks/endpoints"
        HTTP.Query.form(TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/webhooks/endpoints"
        \.endpointId
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/webhooks/endpoints"
        \.endpointId
        "enable"
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/webhooks/endpoints"
        \.endpointId
        "disable"
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.RotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/webhooks/endpoints"
        \.endpointId
        "rotate-secret"
        HTTP.Body.json(TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.RotateSecret.self)
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Waiters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/webhooks/endpoints"
        \.endpointId
        "waiters"
        HTTP.Body.json(TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters.self)
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("filter[webhook]")
        public var filterWebhook: String?

        public init(filterWebhook: String? = nil) {
            self.filterWebhook = filterWebhook
        }
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateSecret: Hashable, Sendable, JSON.Coded {
        @Named("previousSecretTtlSeconds")
        public var previousSecretTtlSeconds: Int64?

        public init(previousSecretTtlSeconds: Int64? = nil) {
            self.previousSecretTtlSeconds = previousSecretTtlSeconds
        }
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Waiters: Hashable, Sendable, JSON.Coded {
        public var match: [String: TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters.Match]?
        public var filter: String?
        public var timeout: String?
        public var tags: TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters.Tags?
        @Named("idempotencyKey")
        public var idempotencyKey: String?
        @Named("idempotencyKeyTTL")
        public var idempotencyKeyTtl: String?

        public init(
            match: [String: TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters.Match]? = nil,
            filter: String? = nil,
            timeout: String? = nil,
            tags: TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters.Tags? = nil,
            idempotencyKey: String? = nil,
            idempotencyKeyTtl: String? = nil
        ) {
            self.match = match
            self.filter = filter
            self.timeout = timeout
            self.tags = tags
            self.idempotencyKey = idempotencyKey
            self.idempotencyKeyTtl = idempotencyKeyTtl
        }
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters.Match {
    public static var coder: `Trigger Dev`.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters.Tags {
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

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters {
    public enum Match: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Endpoints.Request.Waiters {
    public enum Tags: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
