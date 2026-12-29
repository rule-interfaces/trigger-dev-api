public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkActions: BulkActions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TriggerDevContracts.API.V1.BulkActions.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListBulkActionsResult
            func create(_ request: `Trigger Dev`.CreateBulkActionRequestBody) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CreateBulkActionResponse
            func get(bulkActionId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.BulkActionObject
            func abort(bulkActionId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.AbortBulkActionResponse
        }
    }
}

extension TriggerDevContracts.API.V1.BulkActions: HTTP.Interface {}

extension TriggerDevContracts.API.V1.BulkActions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/bulk-actions"
        HTTP.Query.form(TriggerDevContracts.API.V1.BulkActions.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.BulkActions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/bulk-actions"
        HTTP.Body.json(`Trigger Dev`.CreateBulkActionRequestBody.self)
    }
}

extension TriggerDevContracts.API.V1.BulkActions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/bulk-actions"
        \.bulkActionId
    }
}

extension TriggerDevContracts.API.V1.BulkActions.Abort: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/bulk-actions"
        \.bulkActionId
        "abort"
    }
}

extension TriggerDevContracts.API.V1.BulkActions {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.BulkActions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: TriggerDevContracts.API.V1.BulkActions.Request.ListQuery.Page?

        public init(page: TriggerDevContracts.API.V1.BulkActions.Request.ListQuery.Page? = nil) {
            self.page = page
        }
    }
}

extension TriggerDevContracts.API.V1.BulkActions.Request.ListQuery {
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
