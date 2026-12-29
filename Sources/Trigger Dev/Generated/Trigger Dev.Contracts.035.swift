public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Trigger_Dev_Types

extension TriggerDevContracts.API.V1.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Waiters: Waiters.Interface, Sendable {
        public protocol Interface {
            func cancel(waiterId: String) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CancelWebhookWaiterResponse
        }
    }
}

extension TriggerDevContracts.API.V1.Webhooks.Waiters: HTTP.Interface {}

extension TriggerDevContracts.API.V1.Webhooks.Waiters.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/webhooks/waiters"
        \.waiterId
        "cancel"
    }
}
