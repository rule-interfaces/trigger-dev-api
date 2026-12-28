public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TriggerDevContracts.API.V1.Queues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Concurrency: Concurrency.Interface, Sendable {
        public protocol Interface {
            var override: TriggerDevContracts.API.V1.Queues.Concurrency.Override { get }
            var reset: TriggerDevContracts.API.V1.Queues.Concurrency.Reset { get }
        }
    }
}

extension TriggerDevContracts.API.V1.Queues.Concurrency: HTTP.Interface {}
