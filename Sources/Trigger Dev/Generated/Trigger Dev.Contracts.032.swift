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
    public struct Errors: Errors.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TriggerDevContracts.API.V1.Errors.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListErrorsResult
            func get(errorId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ErrorObject
            func resolve(errorId: String, _ request: TriggerDevContracts.API.V1.Errors.Request.Resolve) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ErrorObject
            func ignore(errorId: String, _ request: TriggerDevContracts.API.V1.Errors.Request.Ignore) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ErrorObject
            func unresolve(errorId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ErrorObject
        }
    }
}

extension TriggerDevContracts.API.V1.Errors: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Errors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/errors"
        HTTP.Query.form(TriggerDevContracts.API.V1.Errors.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Errors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/errors"
        \.errorId
    }
}

extension TriggerDevContracts.API.V1.Errors.Resolve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/errors"
        \.errorId
        "resolve"
        HTTP.Body.json(TriggerDevContracts.API.V1.Errors.Request.Resolve.self)
    }
}

extension TriggerDevContracts.API.V1.Errors.Ignore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/errors"
        \.errorId
        "ignore"
        HTTP.Body.json(TriggerDevContracts.API.V1.Errors.Request.Ignore.self)
    }
}

extension TriggerDevContracts.API.V1.Errors.Unresolve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/errors"
        \.errorId
        "unresolve"
    }
}

extension TriggerDevContracts.API.V1.Errors {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Errors.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: TriggerDevContracts.API.V1.Errors.Request.ListQuery.Page?
        public var filter: `Trigger Dev`.ErrorsFilterIndexedForm?

        public init(page: TriggerDevContracts.API.V1.Errors.Request.ListQuery.Page? = nil, filter: `Trigger Dev`.ErrorsFilterIndexedForm? = nil) {
            self.page = page
            self.filter = filter
        }
    }
}

extension TriggerDevContracts.API.V1.Errors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resolve: Hashable, Sendable, JSON.Coded {
        @Named("resolvedInVersion")
        public var resolvedInVersion: String?

        public init(resolvedInVersion: String? = nil) {
            self.resolvedInVersion = resolvedInVersion
        }
    }
}

extension TriggerDevContracts.API.V1.Errors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ignore: Hashable, Sendable, JSON.Coded {
        public var duration: Int64?
        @Named("occurrenceRate")
        public var occurrenceRate: Double?
        @Named("totalOccurrences")
        public var totalOccurrences: Int64?
        public var reason: String?

        public init(duration: Int64? = nil, occurrenceRate: Double? = nil, totalOccurrences: Int64? = nil, reason: String? = nil) {
            self.duration = duration
            self.occurrenceRate = occurrenceRate
            self.totalOccurrences = totalOccurrences
            self.reason = reason
        }
    }
}

extension TriggerDevContracts.API.V1.Errors.Request.ListQuery {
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
