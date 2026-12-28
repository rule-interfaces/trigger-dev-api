public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TriggerDevContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var endpoints: TriggerDevContracts.API.V1.Webhooks.Endpoints { get }
            var waiters: TriggerDevContracts.API.V1.Webhooks.Waiters { get }
            var deliveries: TriggerDevContracts.API.V1.Webhooks.Deliveries { get }
        }
    }
}

extension TriggerDevContracts.API.V1.Webhooks: HTTP.Interface {}
