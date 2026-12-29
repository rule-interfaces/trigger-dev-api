public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V2 {
    public struct Runs: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V2 {
    public var runs: `Trigger Dev`.Path.V2.Runs { .init(contract: contract) }
}
