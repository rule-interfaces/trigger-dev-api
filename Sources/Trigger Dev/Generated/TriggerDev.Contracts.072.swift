public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct Errors: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var errors: TriggerDev.Path.V1.Errors { .init(contract: contract) }
}

extension TriggerDev.Path.V1.Errors {
    public func list(
        page: TriggerDevContracts.API.V1.Errors.Request.ListQuery.Page? = nil,
        filter: TriggerDev.ErrorsFilterIndexedForm? = nil
    ) async throws(TriggerDev.Failure) -> TriggerDev.ListErrorsResult {
        try await self.contract.v1.errors.list(TriggerDevContracts.API.V1.Errors.Request.ListQuery(page: page, filter: filter))
    }
}
