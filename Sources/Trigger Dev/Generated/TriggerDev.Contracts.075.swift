public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Webhooks {
    public struct Waiters: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1.Webhooks {
    public var waiters: TriggerDev.Path.V1.Webhooks.Waiters { .init(contract: contract) }
}
