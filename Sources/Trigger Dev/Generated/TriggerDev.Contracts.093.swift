public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Project {
    public struct EnvvarsStep: Sendable {
        package let contract: TriggerDevContracts.API
        package let projectRef: String
        package let env: String
    }
}

extension TriggerDev.Path.V1.Project {
    public func envvars(_ env: String) -> TriggerDev.Path.V1.Project.EnvvarsStep { .init(contract: contract, projectRef: projectRef, env: env) }
}

extension TriggerDev.Path.V1.Project.EnvvarsStep {
    public func list() async throws(TriggerDev.Failure) -> [TriggerDev.EnvVar] { try await self.contract.v1.projects.envvars.list(projectRef: self.projectRef, env: self.env) }

    public func create(name: String, value: String, availability: TriggerDev.EnvVarAvailability? = nil) async throws(TriggerDev.Failure) -> TriggerDev.SucceedResponse {
        try await self.contract.v1.projects.envvars.create(
            projectRef: self.projectRef,
            env: self.env,
            TriggerDevContracts.API.V1.Projects.Envvars.Request.Create(name: name, value: value, availability: availability)
        )
    }

    public func `import`(variables: [String: String], override: Bool? = nil, availability: TriggerDev.EnvVarAvailability? = nil) async throws(TriggerDev.Failure) -> TriggerDev.SucceedResponse {
        try await self.contract.v1.projects.envvars.`import`(
            projectRef: self.projectRef,
            env: self.env,
            TriggerDevContracts.API.V1.Projects.Envvars.Request.Import(variables: variables, override: override, availability: availability)
        )
    }
}
