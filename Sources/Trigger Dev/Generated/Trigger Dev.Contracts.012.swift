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

extension TriggerDevContracts.API.V1.Query.Dashboards {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Widgets: Widgets.Interface, Sendable {
        public protocol Interface {
            func create(
                dashboardId: String,
                _ request: TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request.Create
            ) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Reply.Create
            func update(
                dashboardId: String,
                widgetId: String,
                _ request: TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request.Update
            ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject
            func delete(
                dashboardId: String,
                widgetId: String,
                _ query: TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request.DeleteQuery
            ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Widgets: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/query/dashboards"
        \.dashboardId
        "widgets"
        HTTP.Body.json(TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request.Create.self)
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/query/dashboards"
        \.dashboardId
        "widgets"
        \.widgetId
        HTTP.Body.json(TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request.Update.self)
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/query/dashboards"
        \.dashboardId
        "widgets"
        \.widgetId
        HTTP.Query.form(TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request.DeleteQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Widgets {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var display: `Trigger Dev`.DashboardWidgetDisplay
        public var id: String?
        public var query: String?
        @Named("fillGaps")
        public var fillGaps: Bool?
        public var position: `Trigger Dev`.DashboardWidgetPosition?
        public var revision: String?

        public init(
            title: String,
            display: `Trigger Dev`.DashboardWidgetDisplay,
            id: String? = nil,
            query: String? = nil,
            fillGaps: Bool? = nil,
            position: `Trigger Dev`.DashboardWidgetPosition? = nil,
            revision: String? = nil
        ) {
            self.title = title
            self.display = display
            self.id = id
            self.query = query
            self.fillGaps = fillGaps
            self.position = position
            self.revision = revision
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var query: String?
        public var display: `Trigger Dev`.DashboardWidgetDisplay?
        @Named("fillGaps")
        public var fillGaps: Bool?
        public var position: `Trigger Dev`.DashboardWidgetPosition?
        public var revision: String?

        public init(
            title: String? = nil,
            query: String? = nil,
            display: `Trigger Dev`.DashboardWidgetDisplay? = nil,
            fillGaps: Bool? = nil,
            position: `Trigger Dev`.DashboardWidgetPosition? = nil,
            revision: String? = nil
        ) {
            self.title = title
            self.query = query
            self.display = display
            self.fillGaps = fillGaps
            self.position = position
            self.revision = revision
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var revision: String?

        public init(revision: String? = nil) {
            self.revision = revision
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Widgets {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Widgets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("widgetId")
        public var widgetId: String?
        public var dashboard: `Trigger Dev`.DashboardObject?

        public init(widgetId: String? = nil, dashboard: `Trigger Dev`.DashboardObject? = nil) {
            self.widgetId = widgetId
            self.dashboard = dashboard
        }
    }
}
