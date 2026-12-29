public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Webhooks: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var webhooks: `Trigger Dev`.Path.V1.Webhooks { .init(contract: contract) }
}
