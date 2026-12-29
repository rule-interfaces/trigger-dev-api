public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Waitpoints: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var waitpoints: `Trigger Dev`.Path.V1.Waitpoints { .init(contract: contract) }
}
