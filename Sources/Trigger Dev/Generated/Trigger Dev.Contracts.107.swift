public import Trigger_Dev_Types

extension `Trigger Dev`.Path {
    public struct V3: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path {
    public var v3: `Trigger Dev`.Path.V3 { .init(contract: contract) }
}
