public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Project {
    public struct EnvvarsStep: Sendable {
        package let contract: TriggerDevContracts.API
        package let projectRef: String
        package let env: String
    }
}

extension `Trigger Dev`.Path.V1.Project {
    public func envvars(_ env: String) -> `Trigger Dev`.Path.V1.Project.EnvvarsStep { .init(contract: contract, projectRef: projectRef, env: env) }
}

extension `Trigger Dev`.Path.V1.Project.EnvvarsStep {
    public func list() async throws(`Trigger Dev`.Failure) -> [`Trigger Dev`.EnvVar] { try await self.contract.v1.projects.envvars.list(projectRef: self.projectRef, env: self.env) }

    public func create(name: String, value: String, availability: `Trigger Dev`.EnvVarAvailability? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SucceedResponse {
        try await self.contract.v1.projects.envvars.create(
            projectRef: self.projectRef,
            env: self.env,
            TriggerDevContracts.API.V1.Projects.Envvars.Request.Create(name: name, value: value, availability: availability)
        )
    }

    public func `import`(
        variables: [String: String],
        override: Bool? = nil,
        availability: `Trigger Dev`.EnvVarAvailability? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.SucceedResponse {
        try await self.contract.v1.projects.envvars.`import`(
            projectRef: self.projectRef,
            env: self.env,
            TriggerDevContracts.API.V1.Projects.Envvars.Request.Import(variables: variables, override: override, availability: availability)
        )
    }
}
