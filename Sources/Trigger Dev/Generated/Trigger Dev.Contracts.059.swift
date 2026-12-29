public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Projects: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var projects: `Trigger Dev`.Path.V1.Projects { .init(contract: contract) }
}
