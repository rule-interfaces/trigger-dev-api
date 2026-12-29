public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Runs: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var runs: `Trigger Dev`.Path.V1.Runs { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Runs {
    public func list(
        page: TriggerDevContracts.API.V1.Runs.Request.ListQuery.Page? = nil,
        filter: `Trigger Dev`.CommonRunsFilterIndexedForm? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListRunsResult {
        try await self.contract.v1.runs.list(TriggerDevContracts.API.V1.Runs.Request.ListQuery(page: page, filter: filter))
    }
}
