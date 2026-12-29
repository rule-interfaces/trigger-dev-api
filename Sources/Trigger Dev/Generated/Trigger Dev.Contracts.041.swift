public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func get(runId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.RetrieveRunResponse
        }
    }
}

extension TriggerDevContracts.API.V3.Runs: HTTP.Interface {}

extension TriggerDevContracts.API.V3.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v3/runs"
        \.runId
    }
}
