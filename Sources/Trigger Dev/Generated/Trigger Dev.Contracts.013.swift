public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboards: Dashboards.Interface, Sendable {
        public protocol Interface {
            var widgets: TriggerDevContracts.API.V1.Query.Dashboards.Widgets { get }
            func list() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Query.Dashboards.Reply.List
            func create(_ request: TriggerDevContracts.API.V1.Query.Dashboards.Request.Create) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject
            func get(dashboardId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject
            func replace(dashboardId: String, _ request: TriggerDevContracts.API.V1.Query.Dashboards.Request.Replace) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject
            func update(dashboardId: String, _ request: TriggerDevContracts.API.V1.Query.Dashboards.Request.Update) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.DashboardObject
            func delete(dashboardId: String) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Query.Dashboards.Reply.Delete
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Query.Dashboards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/query/dashboards"
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/query/dashboards"
        HTTP.Body.json(TriggerDevContracts.API.V1.Query.Dashboards.Request.Create.self)
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/query/dashboards"
        \.dashboardId
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/query/dashboards"
        \.dashboardId
        HTTP.Body.json(TriggerDevContracts.API.V1.Query.Dashboards.Request.Replace.self)
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/query/dashboards"
        \.dashboardId
        HTTP.Body.json(TriggerDevContracts.API.V1.Query.Dashboards.Request.Update.self)
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/query/dashboards"
        \.dashboardId
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String?
        public var widgets: [`Trigger Dev`.DashboardWidgetInput]?

        public init(title: String, description: String? = nil, widgets: [`Trigger Dev`.DashboardWidgetInput]? = nil) {
            self.title = title
            self.description = description
            self.widgets = widgets
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var widgets: [`Trigger Dev`.DashboardWidgetInput]
        public var title: String?
        public var description: String?
        public var revision: String?

        public init(widgets: [`Trigger Dev`.DashboardWidgetInput], title: String? = nil, description: String? = nil, revision: String? = nil) {
            self.widgets = widgets
            self.title = title
            self.description = description
            self.revision = revision
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        public var revision: String?

        public init(title: String? = nil, description: String? = nil, revision: String? = nil) {
            self.title = title
            self.description = description
            self.revision = revision
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var dashboards: [TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards]?

        public init(dashboards: [TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards]? = nil) {
            self.dashboards = dashboards
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "builtIn": .builtIn
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .builtIn: "builtIn"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards.Widgets.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bignumber": .bignumber
            case "chart": .chart
            case "table": .table
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bignumber: "bignumber"
        case .chart: "chart"
        case .table: "table"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards.Widgets {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bignumber
        case chart
        case table
        case other(String)
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case builtIn
        case custom
        case other(String)
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Widgets: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var query: String?
        public var type: TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards.Widgets.TypeValue?

        public init(id: String? = nil, title: String? = nil, query: String? = nil, type: TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards.Widgets.TypeValue? = nil) {
            self.id = id
            self.title = title
            self.query = query
            self.type = type
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Dashboards.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dashboards: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var title: String?
        public var type: TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards.TypeValue?
        public var description: String?
        public var widgets: [TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards.Widgets]?

        public init(
            key: String? = nil,
            title: String? = nil,
            type: TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards.TypeValue? = nil,
            description: String? = nil,
            widgets: [TriggerDevContracts.API.V1.Query.Dashboards.Reply.List.Dashboards.Widgets]? = nil
        ) {
            self.key = key
            self.title = title
            self.type = type
            self.description = description
            self.widgets = widgets
        }
    }
}
