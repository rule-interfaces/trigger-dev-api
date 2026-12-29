public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Batches: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var batches: TriggerDev.Path.V1.Batches { .init(contract: contract) }
}
