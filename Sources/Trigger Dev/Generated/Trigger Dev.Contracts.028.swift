public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Waitpoints.Tokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Callback: Callback.Interface, Sendable {
        public protocol Interface {
            func complete(waitpointId: String, callbackHash: String, _ request: JSON) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CompleteWaitpointTokenResponse
        }
    }
}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.Callback: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Waitpoints.Tokens.Callback.Complete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/waitpoints/tokens"
        \.waitpointId
        "callback"
        \.callbackHash
        HTTP.Body.json(JSON.self)
    }
}
