public import Trigger_Dev_Types

extension TriggerDev.Path {
    public struct V2: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path {
    public var v2: TriggerDev.Path.V2 { .init(contract: contract) }
}
