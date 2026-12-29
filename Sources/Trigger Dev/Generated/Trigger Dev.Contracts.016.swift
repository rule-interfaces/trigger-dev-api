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
import JSON
import JSON_IETF_RFC_3339
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func list(projectRef: String, _ query: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListRunsResult
        }
    }
}

extension TriggerDevContracts.API.V1.Projects.Runs: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Projects.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/projects"
        \.projectRef
        "runs"
        HTTP.Query.form(TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Projects.Runs {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Projects.Runs.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Page?
        public var filter: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter?

        public init(page: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Page? = nil, filter: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter? = nil) {
            self.page = page
            self.filter = filter
        }
    }
}

extension TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter.Status {
    public var description: String { rawValue }
}

extension TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter.Env {
    public var description: String { rawValue }
}

extension TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var period: String?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, period: String? = nil) {
            self.from = from
            self.to = to
            self.period = period
        }
    }
}

extension TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pendingVersion = "PENDING_VERSION"
        case queued = "QUEUED"
        case executing = "EXECUTING"
        case reattempting = "REATTEMPTING"
        case frozen = "FROZEN"
        case completed = "COMPLETED"
        case canceled = "CANCELED"
        case failed = "FAILED"
        case crashed = "CRASHED"
        case interrupted = "INTERRUPTED"
        case systemFailure = "SYSTEM_FAILURE"
    }
}

extension TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter {
    public enum Env: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dev
        case staging
        case prod
    }
}

extension TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery {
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

extension TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery {
    @Form(keys: .snake)
    public struct Filter: Hashable, Sendable, Form.Coded {
        @Named("createdAt")
        public var createdAt: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter.CreatedAt?
        public var status: [TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter.Status]?
        @Named("taskIdentifier")
        public var taskIdentifier: [String]?
        public var version: [String]?
        @Named("bulkAction")
        public var bulkAction: String?
        public var schedule: String?
        @Named("isTest")
        public var isTest: Bool?
        public var tag: [String]?
        public var error: String?
        public var env: [TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter.Env]?

        public init(
            createdAt: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter.CreatedAt? = nil,
            status: [TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter.Status]? = nil,
            taskIdentifier: [String]? = nil,
            version: [String]? = nil,
            bulkAction: String? = nil,
            schedule: String? = nil,
            isTest: Bool? = nil,
            tag: [String]? = nil,
            error: String? = nil,
            env: [TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter.Env]? = nil
        ) {
            self.createdAt = createdAt
            self.status = status
            self.taskIdentifier = taskIdentifier
            self.version = version
            self.bulkAction = bulkAction
            self.schedule = schedule
            self.isTest = isTest
            self.tag = tag
            self.error = error
            self.env = env
        }
    }
}
