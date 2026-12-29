public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Project {
    public struct Envvars: Sendable {
        package let contract: TriggerDevContracts.API
        package let projectRef: String
    }
}

extension TriggerDev.Path.V1.Project {
    public var envvars: TriggerDev.Path.V1.Project.Envvars { .init(contract: contract, projectRef: projectRef) }
}
