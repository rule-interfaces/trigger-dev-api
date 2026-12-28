public import TriggerDev_Types

extension TriggerDev.Path.V1 {
    public struct Webhooks: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var webhooks: TriggerDev.Path.V1.Webhooks { .init(contract: contract) }
}
