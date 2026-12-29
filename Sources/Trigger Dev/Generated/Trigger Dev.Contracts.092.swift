public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Project {
    public struct Envvars: Sendable {
        package let contract: TriggerDevContracts.API
        package let projectRef: String
    }
}

extension `Trigger Dev`.Path.V1.Project {
    public var envvars: `Trigger Dev`.Path.V1.Project.Envvars { .init(contract: contract, projectRef: projectRef) }
}
