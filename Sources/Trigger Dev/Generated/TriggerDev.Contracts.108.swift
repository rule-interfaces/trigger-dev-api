public import Trigger_Dev_Types

extension TriggerDev.Path.V3 {
    public struct Runs: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V3 {
    public var runs: TriggerDev.Path.V3.Runs { .init(contract: contract) }
}
