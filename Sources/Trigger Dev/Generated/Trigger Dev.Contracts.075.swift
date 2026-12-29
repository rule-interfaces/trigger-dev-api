public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Webhooks {
    public struct Waiters: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1.Webhooks {
    public var waiters: `Trigger Dev`.Path.V1.Webhooks.Waiters { .init(contract: contract) }
}
