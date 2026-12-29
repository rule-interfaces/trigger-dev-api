public import Trigger_Dev_Types

extension `Trigger Dev`.Path.V1 {
    public struct BulkActions: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension `Trigger Dev`.Path.V1 {
    public var bulkActions: `Trigger Dev`.Path.V1.BulkActions { .init(contract: contract) }
}

extension `Trigger Dev`.Path.V1.BulkActions {
    public func list(page: TriggerDevContracts.API.V1.BulkActions.Request.ListQuery.Page? = nil) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.ListBulkActionsResult {
        try await self.contract.v1.bulkActions.list(TriggerDevContracts.API.V1.BulkActions.Request.ListQuery(page: page))
    }

    public func create(_ request: `Trigger Dev`.CreateBulkActionRequestBody) async throws(`Trigger Dev`.Failure) -> `Trigger Dev`.CreateBulkActionResponse {
        try await self.contract.v1.bulkActions.create(request)
    }
}
