public import TriggerDev_Types

extension TriggerDev.Path.V1 {
    public struct Tasks: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var tasks: TriggerDev.Path.V1.Tasks { .init(contract: contract) }
}
