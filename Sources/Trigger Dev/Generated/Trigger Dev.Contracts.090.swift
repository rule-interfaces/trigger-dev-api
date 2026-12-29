public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Project: Sendable {
        package let contract: TriggerDevContracts.API
        package let projectRef: String
    }
}

extension `Trigger Dev`.Path.V1 {
    public func project(_ projectRef: String) -> `Trigger Dev`.Path.V1.Project { .init(contract: contract, projectRef: projectRef) }
}
