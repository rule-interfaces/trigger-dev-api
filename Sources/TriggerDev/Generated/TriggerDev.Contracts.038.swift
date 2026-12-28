public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TriggerDevContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var schedules: TriggerDevContracts.API.V1.Schedules { get }
            var timezones: TriggerDevContracts.API.V1.Timezones { get }
            var runs: TriggerDevContracts.API.V1.Runs { get }
            var deployments: TriggerDevContracts.API.V1.Deployments { get }
            var query: TriggerDevContracts.API.V1.Query { get }
            var bulkActions: TriggerDevContracts.API.V1.BulkActions { get }
            var projects: TriggerDevContracts.API.V1.Projects { get }
            var tasks: TriggerDevContracts.API.V1.Tasks { get }
            var batches: TriggerDevContracts.API.V1.Batches { get }
            var queues: TriggerDevContracts.API.V1.Queues { get }
            var concurrencyLimits: TriggerDevContracts.API.V1.ConcurrencyLimits { get }
            var waitpoints: TriggerDevContracts.API.V1.Waitpoints { get }
            var sessions: TriggerDevContracts.API.V1.Sessions { get }
            var errors: TriggerDevContracts.API.V1.Errors { get }
            var webhooks: TriggerDevContracts.API.V1.Webhooks { get }
        }
    }
}

extension TriggerDevContracts.API.V1: HTTP.Interface {}
