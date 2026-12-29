import Coder_Macros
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
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get() async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V1.Query.Schema.Reply.Get
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Schema: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Query.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/query/schema"
    }
}

extension TriggerDevContracts.API.V1.Query.Schema {
    public enum Reply {}
}

extension TriggerDevContracts.API.V1.Query.Schema.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var tables: [TriggerDevContracts.API.V1.Query.Schema.Reply.Get.Tables]?

        public init(tables: [TriggerDevContracts.API.V1.Query.Schema.Reply.Get.Tables]? = nil) {
            self.tables = tables
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Schema.Reply.Get.Tables {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Columns: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?
        public var description: String?
        public var example: String?
        @Named("allowedValues")
        public var allowedValues: [String]?
        @Named("coreColumn")
        public var coreColumn: Bool?

        public init(name: String? = nil, type: String? = nil, description: String? = nil, example: String? = nil, allowedValues: [String]? = nil, coreColumn: Bool? = nil) {
            self.name = name
            self.type = type
            self.description = description
            self.example = example
            self.allowedValues = allowedValues
            self.coreColumn = coreColumn
        }
    }
}

extension TriggerDevContracts.API.V1.Query.Schema.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tables: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        @Named("timeColumn")
        public var timeColumn: String?
        public var columns: [TriggerDevContracts.API.V1.Query.Schema.Reply.Get.Tables.Columns]?

        public init(name: String? = nil, description: String? = nil, timeColumn: String? = nil, columns: [TriggerDevContracts.API.V1.Query.Schema.Reply.Get.Tables.Columns]? = nil) {
            self.name = name
            self.description = description
            self.timeColumn = timeColumn
            self.columns = columns
        }
    }
}
