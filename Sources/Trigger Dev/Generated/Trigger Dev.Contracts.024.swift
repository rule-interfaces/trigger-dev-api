public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Queues.Concurrency {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reset: Reset.Interface, Sendable {
        public protocol Interface {
            func create(queueParam: String, _ request: TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request.Create) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.QueueObject
        }
    }
}

extension TriggerDevContracts.API.V1.Queues.Concurrency.Reset: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/queues"
        \.queueParam
        "concurrency/reset"
        HTTP.Body.json(TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request.Create.self)
    }
}

extension TriggerDevContracts.API.V1.Queues.Concurrency.Reset {
    public enum Request {}
}

extension TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request.Create.TypeValue?

        public init(type: TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request.Create.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "id": .id
            case "task": .task
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .id: "id"
        case .task: "task"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension TriggerDevContracts.API.V1.Queues.Concurrency.Reset.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case task
        case custom
        case other(String)
    }
}
