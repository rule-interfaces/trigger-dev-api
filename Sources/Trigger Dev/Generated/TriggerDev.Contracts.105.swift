public import Trigger_Dev_Types

extension TriggerDev.Path.V2 {
    public struct Runs: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V2 {
    public var runs: TriggerDev.Path.V2.Runs { .init(contract: contract) }
}
