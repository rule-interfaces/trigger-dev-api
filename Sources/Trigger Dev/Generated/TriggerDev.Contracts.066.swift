public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Waitpoints: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var waitpoints: TriggerDev.Path.V1.Waitpoints { .init(contract: contract) }
}
