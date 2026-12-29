public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func cancel(runId: String) async throws(`Trigger Dev`.Failure) -> TriggerDevContracts.API.V2.Runs.Reply.Cancel
        }
    }
}

extension TriggerDevContracts.API.V2.Runs: HTTP.Interface {}

extension TriggerDevContracts.API.V2.Runs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/runs"
        \.runId
        "cancel"
    }
}

extension TriggerDevContracts.API.V2.Runs {
    public enum Reply {}
}

extension TriggerDevContracts.API.V2.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
