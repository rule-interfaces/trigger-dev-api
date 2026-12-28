public import TriggerDev_Types

extension TriggerDev.Path.V1 {
    public struct Projects: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var projects: TriggerDev.Path.V1.Projects { .init(contract: contract) }
}
