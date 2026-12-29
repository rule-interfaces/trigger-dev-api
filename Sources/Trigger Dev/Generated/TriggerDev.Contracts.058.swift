public import Trigger_Dev_Types

extension TriggerDev.Path.V1 {
    public struct BulkActions: Sendable {
        package let contract: TriggerDevContracts.API
    }
}

extension TriggerDev.Path.V1 {
    public var bulkActions: TriggerDev.Path.V1.BulkActions { .init(contract: contract) }
}

extension TriggerDev.Path.V1.BulkActions {
    public func list(page: TriggerDevContracts.API.V1.BulkActions.Request.ListQuery.Page? = nil) async throws(TriggerDev.Failure) -> TriggerDev.ListBulkActionsResult {
        try await self.contract.v1.bulkActions.list(TriggerDevContracts.API.V1.BulkActions.Request.ListQuery(page: page))
    }

    public func create(_ request: TriggerDev.CreateBulkActionRequestBody) async throws(TriggerDev.Failure) -> TriggerDev.CreateBulkActionResponse {
        try await self.contract.v1.bulkActions.create(request)
    }
}
