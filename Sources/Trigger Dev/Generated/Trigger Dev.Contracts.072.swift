public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct Errors: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var errors: `Trigger Dev`.Path.V1.Errors { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.Errors {
    public func list(
        page: TriggerDevContracts.API.V1.Errors.Request.ListQuery.Page? = nil,
        filter: `Trigger Dev`.ErrorsFilterIndexedForm? = nil
    ) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListErrorsResult {
        try await self.contract.v1.errors.list(TriggerDevContracts.API.V1.Errors.Request.ListQuery(page: page, filter: filter))
    }
}
