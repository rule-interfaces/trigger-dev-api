public import Coder
public import HTTP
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
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            var schema: TriggerDevContracts.API.V1.Query.Schema { get }
            var dashboards: TriggerDevContracts.API.V1.Query.Dashboards { get }
            func execute(_ request: TriggerDevContracts.API.V1.Query.Request.Execute) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ExecuteQueryResponse
        }
    }
}

extension TriggerDevContracts.API.V1.Query: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Query.Execute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/query"
        HTTP.Body.json(TriggerDevContracts.API.V1.Query.Request.Execute.self)
    }
}

extension TriggerDevContracts.API.V1.Query {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Execute: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var scope: TriggerDevContracts.API.V1.Query.Request.Execute.Scope?
        public var period: String?
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var format: TriggerDevContracts.API.V1.Query.Request.Execute.Format?

        public init(
            query: String,
            scope: TriggerDevContracts.API.V1.Query.Request.Execute.Scope? = nil,
            period: String? = nil,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            format: TriggerDevContracts.API.V1.Query.Request.Execute.Format? = nil
        ) {
            self.query = query
            self.scope = scope
            self.period = period
            self.from = from
            self.to = to
            self.format = format
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Request.Execute.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "environment": .environment
            case "project": .project
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .environment: "environment"
        case .project: "project"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Request.Execute.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "csv": .csv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .csv: "csv"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Request.Execute {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environment
        case project
        case organization
        case other(String)
    }
}

extension TriggerDevContracts.API.V1.Query.Request.Execute {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case csv
        case other(String)
    }
}
