public import Trigger_Dev_Types

extension `Trigger Dev`.Path {
    public struct V2: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path {
    public var v2: `Trigger Dev`.Path.V2 { .init(contract: contract) }
}
