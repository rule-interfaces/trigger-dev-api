public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Project {
    public struct Envvar: Sendable {
        package let contract: TriggerDevContracts.API
        package let projectRef: String
        package let env: String
        package let name: String
    }
}

extension `Trigger Dev`.Path.V1.Project {
    public func envvar(_ env: String, _ name: String) -> `Trigger Dev`.Path.V1.Project.Envvar { .init(contract: contract, projectRef: projectRef, env: env, name: name) }
}

extension `Trigger Dev`.Path.V1.Project.Envvar {
    public func get() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.EnvVarValue { try await self.contract.v1.projects.envvars.get(projectRef: self.projectRef, env: self.env, name: self.name) }

    public func replace(value: String, availability: `Trigger Dev`.EnvVarAvailability? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SucceedResponse {
        try await self.contract.v1.projects.envvars.replace(
            projectRef: self.projectRef,
            env: self.env,
            name: self.name,
            TriggerDevContracts.API.V1.Projects.Envvars.Request.Replace(value: value, availability: availability)
        )
    }

    public func delete() async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SucceedResponse {
        try await self.contract.v1.projects.envvars.delete(projectRef: self.projectRef, env: self.env, name: self.name)
    }
}
