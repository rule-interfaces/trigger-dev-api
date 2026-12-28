public import TriggerDev_Types

extension TriggerDev.Path {
    public struct V3: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path {
    public var v3: TriggerDev.Path.V3 { .init(contract: contract) }
}
