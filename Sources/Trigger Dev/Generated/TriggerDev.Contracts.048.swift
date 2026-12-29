public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Runs: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var runs: TriggerDev.Path.V1.Runs { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Runs {
    public func list(
        page: TriggerDevContracts.API.V1.Runs.Request.ListQuery.Page? = nil,
        filter: TriggerDev.CommonRunsFilterIndexedForm? = nil
    ) async throws(TriggerDev.Failure) -> TriggerDev.ListRunsResult {
        try await self.contract.v1.runs.list(TriggerDevContracts.API.V1.Runs.Request.ListQuery(page: page, filter: filter))
    }
}
