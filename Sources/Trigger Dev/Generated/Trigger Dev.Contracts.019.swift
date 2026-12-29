public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Tasks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TriggerDevContracts.API.V1.Tasks.Batch.Request.Create) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.BatchTriggerTaskResponse
        }
    }
}

extension TriggerDevContracts.API.V1.Tasks.Batch: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Tasks.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/tasks/batch"
        HTTP.Body.json(TriggerDevContracts.API.V1.Tasks.Batch.Request.Create.self)
    }
}

extension TriggerDevContracts.API.V1.Tasks.Batch {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Tasks.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [`Trigger Dev`.BatchTriggerTaskRequestBodyItem]

        public init(items: [`Trigger Dev`.BatchTriggerTaskRequestBodyItem]) {
            self.items = items
        }
    }
}
