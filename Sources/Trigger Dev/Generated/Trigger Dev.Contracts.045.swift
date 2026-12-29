public import Trigger_Dev_Types

extension `Trigger Dev`.Path {
    public struct V1: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path {
    public var v1: `Trigger Dev`.Path.V1 { .init(contract: contract) }
}
