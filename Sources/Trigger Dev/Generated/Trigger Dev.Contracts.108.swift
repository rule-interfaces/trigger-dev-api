public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V3 {
    public struct Runs: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V3 {
    public var runs: `Trigger Dev`.Path.V3.Runs { .init(contract: contract) }
}
