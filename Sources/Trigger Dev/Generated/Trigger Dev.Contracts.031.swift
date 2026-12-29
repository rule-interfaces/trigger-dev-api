public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TriggerDevContracts.API.V1.Sessions.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListSessionsResult
            func create(
                _ request: TriggerDevContracts.API.V1.Sessions.Request.Create
            ) async throws(`Trigger Dev`.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, `Trigger Dev`.CreatedSessionResponseBody>
            func get(session: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SessionObject
            func update(session: String, _ request: TriggerDevContracts.API.V1.Sessions.Request.Update) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SessionObject
            func close(session: String, _ request: TriggerDevContracts.API.V1.Sessions.Request.Close) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SessionObject
        }
    }
}

extension TriggerDevContracts.API.V1.Sessions: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        HTTP.Query.form(TriggerDevContracts.API.V1.Sessions.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sessions"
        HTTP.Body.json(TriggerDevContracts.API.V1.Sessions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<`Trigger Dev`.CreatedSessionResponseBody.Codec>>, `Trigger Dev`.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(`Trigger Dev`.CreatedSessionResponseBody.coder)), or: `Trigger Dev`.Failure.refusal)
    }
}

extension TriggerDevContracts.API.V1.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        \.session
    }
}

extension TriggerDevContracts.API.V1.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/sessions"
        \.session
        HTTP.Body.json(TriggerDevContracts.API.V1.Sessions.Request.Update.self)
    }
}

extension TriggerDevContracts.API.V1.Sessions.Close: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sessions"
        \.session
        "close"
        HTTP.Body.json(TriggerDevContracts.API.V1.Sessions.Request.Close.self)
    }
}

extension TriggerDevContracts.API.V1.Sessions {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Sessions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: TriggerDevContracts.API.V1.Sessions.Request.ListQuery.Page?
        public var filter: `Trigger Dev`.SessionsFilterIndexedForm?

        public init(page: TriggerDevContracts.API.V1.Sessions.Request.ListQuery.Page? = nil, filter: `Trigger Dev`.SessionsFilterIndexedForm? = nil) {
            self.page = page
            self.filter = filter
        }
    }
}

extension TriggerDevContracts.API.V1.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("taskIdentifier")
        public var taskIdentifier: String
        @Named("triggerConfig")
        public var triggerConfig: `Trigger Dev`.SessionTriggerConfig
        @Named("externalId")
        public var externalId: String?
        public var tags: [String]?
        public var metadata: JSON?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            type: String,
            taskIdentifier: String,
            triggerConfig: `Trigger Dev`.SessionTriggerConfig,
            externalId: String? = nil,
            tags: [String]? = nil,
            metadata: JSON? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.type = type
            self.taskIdentifier = taskIdentifier
            self.triggerConfig = triggerConfig
            self.externalId = externalId
            self.tags = tags
            self.metadata = metadata
            self.expiresAt = expiresAt
        }
    }
}

extension TriggerDevContracts.API.V1.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var tags: [String]?
        public var metadata: JSON?
        @Named("externalId")
        public var externalId: String?

        public init(tags: [String]? = nil, metadata: JSON? = nil, externalId: String? = nil) {
            self.tags = tags
            self.metadata = metadata
            self.externalId = externalId
        }
    }
}

extension TriggerDevContracts.API.V1.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Close: Hashable, Sendable, JSON.Coded {
        public var reason: String?

        public init(reason: String? = nil) {
            self.reason = reason
        }
    }
}

extension TriggerDevContracts.API.V1.Sessions.Request.ListQuery {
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
