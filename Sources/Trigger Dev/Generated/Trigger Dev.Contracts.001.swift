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
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TriggerDevContracts.API.V1.Schedules.Request.ListQuery) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListSchedulesResult
            func create(_ request: TriggerDevContracts.API.V1.Schedules.Request.Create) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ScheduleObject
            func get(scheduleId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ScheduleObject
            func replace(scheduleId: String, _ request: TriggerDevContracts.API.V1.Schedules.Request.Replace) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ScheduleObject
            func delete(scheduleId: String) async throws(`Trigger Dev`.Failure)
            func deactivate(scheduleId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ScheduleObject
            func activate(scheduleId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ScheduleObject
        }
    }
}

extension TriggerDevContracts.API.V1.Schedules: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Schedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/schedules"
        HTTP.Query.form(TriggerDevContracts.API.V1.Schedules.Request.ListQuery.self)
    }
}

extension TriggerDevContracts.API.V1.Schedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/schedules"
        HTTP.Body.json(TriggerDevContracts.API.V1.Schedules.Request.Create.self)
    }
}

extension TriggerDevContracts.API.V1.Schedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/schedules"
        \.scheduleId
    }
}

extension TriggerDevContracts.API.V1.Schedules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/schedules"
        \.scheduleId
        HTTP.Body.json(TriggerDevContracts.API.V1.Schedules.Request.Replace.self)
    }
}

extension TriggerDevContracts.API.V1.Schedules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/schedules"
        \.scheduleId
    }
}

extension TriggerDevContracts.API.V1.Schedules.Deactivate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/schedules"
        \.scheduleId
        "deactivate"
    }
}

extension TriggerDevContracts.API.V1.Schedules.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/schedules"
        \.scheduleId
        "activate"
    }
}

extension TriggerDevContracts.API.V1.Schedules {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Schedules.Request {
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

extension TriggerDevContracts.API.V1.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var task: String
        public var cron: String
        @Named("deduplicationKey")
        public var deduplicationKey: String
        @Named("externalId")
        public var externalId: String?
        public var timezone: String?

        public init(task: String, cron: String, deduplicationKey: String, externalId: String? = nil, timezone: String? = nil) {
            self.task = task
            self.cron = cron
            self.deduplicationKey = deduplicationKey
            self.externalId = externalId
            self.timezone = timezone
        }
    }
}

extension TriggerDevContracts.API.V1.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var task: String
        public var cron: String
        @Named("externalId")
        public var externalId: String?
        public var timezone: String?

        public init(task: String, cron: String, externalId: String? = nil, timezone: String? = nil) {
            self.task = task
            self.cron = cron
            self.externalId = externalId
            self.timezone = timezone
        }
    }
}
