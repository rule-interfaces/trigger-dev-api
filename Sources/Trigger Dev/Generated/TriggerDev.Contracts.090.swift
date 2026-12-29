public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Project: Sendable {
        package let contract: TriggerDevContracts.API
        package let projectRef: String
    }
}

extension TriggerDev.Path.V1 {
    public func project(_ projectRef: String) -> TriggerDev.Path.V1.Project { .init(contract: contract, projectRef: projectRef) }
}
