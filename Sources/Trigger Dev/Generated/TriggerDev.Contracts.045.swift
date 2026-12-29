public import Trigger_Dev_Types

extension TriggerDev.Path {
    public struct V1: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path {
    public var v1: TriggerDev.Path.V1 { .init(contract: contract) }
}
