public import Trigger_Dev_Types

extension TriggerDev.Path.V1.Project {
    public struct Runs: Sendable {
        package let contract: TriggerDevContracts.API
        package let projectRef: String
    }
}

extension TriggerDev.Path.V1.Project {
    public var runs: TriggerDev.Path.V1.Project.Runs { .init(contract: contract, projectRef: projectRef) }
}

extension TriggerDev.Path.V1.Project.Runs {
    public func list(
        page: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Page? = nil,
        filter: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter? = nil
    ) async throws(TriggerDev.Failure) -> TriggerDev.ListRunsResult {
        try await self.contract.v1.projects.runs.list(projectRef: self.projectRef, TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery(page: page, filter: filter))
    }
}
