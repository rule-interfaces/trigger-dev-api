public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1.Project {
    public struct Runs: Sendable {
        package let contract: TriggerDevContracts.API
        package let projectRef: String
    }
}

extension `Trigger Dev`.Path.V1.Project {
    public var runs: `Trigger Dev`.Path.V1.Project.Runs { .init(contract: contract, projectRef: projectRef) }
}

extension `Trigger Dev`.Path.V1.Project.Runs {
    public func list(
        page: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Page? = nil,
        filter: TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery.Filter? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListRunsResult {
        try await self.contract.v1.projects.runs.list(projectRef: self.projectRef, TriggerDevContracts.API.V1.Projects.Runs.Request.ListQuery(page: page, filter: filter))
    }
}
