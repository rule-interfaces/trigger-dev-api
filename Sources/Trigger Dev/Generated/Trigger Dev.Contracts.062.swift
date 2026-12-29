public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Batches: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var batches: `Trigger Dev`.Path.V1.Batches { .init(contract: contract) }
}
